# frozen_string_literal: true

require_relative 'wif_test_case'
require 'net/http'
require 'open3'

module Elevenlabs
  module WorkloadIdentity
    # Runs the shared WIF conformance scenarios (~/elevenlabs/wif-conformance) against the fake server.
    class ConformanceTest < WifTestCase
      def self.conformance_dir
        configured = ENV.fetch('WIF_CONFORMANCE_DIR', '')
        return configured unless configured.empty?

        candidates = [File.expand_path('../../../../wif-conformance', __dir__), File.expand_path('../../../../../wif-conformance', __dir__),
                      File.join(Dir.home, 'elevenlabs', 'wif-conformance')]
        candidates.find { |dir| File.file?(File.join(dir, 'go.mod')) } || candidates.first
      end

      def self.server_url
        return @server_url if @server_url

        url = ENV.fetch('WIF_CONFORMANCE_URL', '')
        return @server_url = url unless url.empty?

        binary = File.join(Dir.tmpdir, "wif-fake-server-#{Process.pid}")
        output, status = Open3.capture2e('go', 'build', '-o', binary, './cmd/wif-fake-server', chdir: conformance_dir)
        raise "building the fake server:\n#{output}" unless status.success?

        stdin, stdout, @wait = Open3.popen2(binary)
        stdin.close
        line = stdout.gets.to_s
        Minitest.after_run do
          Process.kill('TERM', @wait.pid)
        rescue StandardError
          nil
        end
        @server_url = JSON.parse(line).fetch('listening')
      rescue Errno::ENOENT
        nil
      end

      scenarios = Dir[File.join(conformance_dir, 'scenarios', '*.json')]
      if scenarios.empty?
        define_method(:test_scenarios_found) { skip "conformance repo not found at #{self.class.conformance_dir}" }
      else
        scenarios.each do |path|
          define_method("test_#{File.basename(path, '.json').tr('-', '_')}") { run_scenario(path) }
        end
      end

      private

      def run_scenario(path)
        server = self.class.server_url
        skip 'go is not installed' if server.nil?
        @messages = []
        scenario = JSON.parse(File.read(path))
        driver = scenario.delete('driver') || {}
        setup = post_json("#{server}/_control/reset", scenario)
        (setup['env'] || {}).merge(driver['env'] || {}).each { |name, value| ENV[name] = value.to_s }
        config_path = File.join(@dir, 'wif.json')
        File.write(config_path, JSON.generate(config(scenario, setup['source_token'].to_s)))
        env_config = driver['env_config'] == true
        ENV['ELEVENLABS_WIF_CONFIG'] = config_path if env_config
        logger = RecordingLogger.new
        options = { base_url: setup['base_url'], logger: logger, max_retries: 0 }
        if driver['client'] == 'api_key_arg'
          options[:api_key] = driver['api_key'].to_s
        elsif !env_config
          options[:workload_identity] = Credentials.from_file(config_path)
        end
        now = 1000.0
        set_clock(now)
        client = Elevenlabs::Client.new(**options)
        (driver['steps'] || []).each do |step|
          expected = step.fetch('expect', 'ok')
          expected = JSON.generate(expected) unless expected.is_a?(String)
          if step.key?('advance_clock')
            now += step['advance_clock'].to_f
            set_clock(now)
          elsif step.key?('websocket')
            assert_equal '/v1/speech-to-text/realtime', step['websocket']
            assert_equal expected, open_websocket(client), 'websocket'
          else
            assert_equal 'GET /v1/user', step['call']
            count = [step.fetch('parallel', 1).to_i, 1].max
            results = Array.new(count) { Thread.new { call_user(client) } }.map(&:value)

            results.each_with_index { |result, i| assert_equal expected, result, "call #{i}" }
          end
        end
        check_report(server, logger)
      end

      def config(scenario, source_token)
        kind = scenario.dig('source', 'type').to_s
        token_source = if kind == 'static'
                         File.write(File.join(@dir, 'source-token'), source_token)
                         { 'type' => 'file', 'path' => 'source-token' }
                       else
                         source = { 'type' => kind == 'github' ? 'github_actions' : kind }
                         audience = scenario.dig('source', 'audience').to_s
                         source['audience'] = audience unless audience.empty?
                         source
                       end
        config = {
          'type' => 'elevenlabs_workload_identity_federation', 'version' => 1,
          'pool' => scenario['pool'].to_s, 'resource' => scenario['resource'].to_s, 'token_source' => token_source
        }
        config['scope'] = scenario['scope'] unless scenario['scope'].to_s.empty?
        config
      end

      def call_user(client)
        client.user.get
        'ok'
      rescue StandardError => e
        classify(e)
      end

      def open_websocket(client)
        client.speech_to_text.realtime(model_id: 'scribe_v2_realtime', connect_timeout: 30).close
        'ok'
      rescue StandardError => e
        classify(e)
      end

      def classify(error)
        wif = Error.find(error)
        if wif
          @messages << wif.message << error.message
          return wif.category
        end
        return error.code.to_s if error.is_a?(::Elevenlabs::Errors::ResponseError)
        return error.status_code.to_s if error.is_a?(::Elevenlabs::Errors::WebSocketHandshakeError) && error.status_code
        return 'ok' if error.is_a?(::Elevenlabs::Internal::Errors::TypeError) || error.is_a?(::Elevenlabs::Internal::Errors::ConstraintError)

        @messages << error.message
        "error: #{error.class}: #{error.message}"
      end

      def check_report(server, logger)
        report = JSON.parse(Net::HTTP.get(URI("#{server}/_control/report")))

        assert report['passed'], "conformance failures:\n#{Array(report['failures']).join("\n")}"
        visible = "#{logger.text}\n#{@messages.join("\n")}"
        leaked = Array(report['secrets']).count { |secret| !secret.empty? && visible.include?(secret) }

        assert_equal 0, leaked, "#{leaked} credential(s) leaked into logs or errors"
      end

      def post_json(url, body)
        uri = URI(url)
        response = Net::HTTP.post(uri, JSON.generate(body), 'Content-Type' => 'application/json')

        assert_equal '200', response.code, "reset: #{response.body}"
        JSON.parse(response.body)
      end
    end
  end
end

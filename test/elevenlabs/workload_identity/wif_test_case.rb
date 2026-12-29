# frozen_string_literal: true

require 'minitest/autorun'
require 'fileutils'
require 'json'
require 'socket'
require 'tmpdir'
require 'elevenlabs'
require 'elevenlabs/workload_identity'

module Elevenlabs
  module WorkloadIdentity
    # Records log lines so tests can check what was logged and that no secret was.
    class RecordingLogger
      attr_reader :lines

      def initialize
        @lines = []
        @lock = Mutex.new
      end

      %i[debug info warn error].each do |level|
        define_method(level) { |message| @lock.synchronize { @lines << "#{level}: #{message}" } }
      end

      def text = @lock.synchronize { @lines.join("\n") }
    end

    # Isolates the environment, the WIF clock and WebMock for each test.
    class WifTestCase < Minitest::Test
      ENV_NAMES = %w[
        ELEVENLABS_API_KEY ELEVENLABS_WIF_CONFIG ELEVENLABS_TEST_CLOCK_PATH ACTIONS_ID_TOKEN_REQUEST_URL ACTIONS_ID_TOKEN_REQUEST_TOKEN
        GCE_METADATA_HOST AZURE_POD_IDENTITY_AUTHORITY_HOST IDENTITY_ENDPOINT AWS_REGION AWS_DEFAULT_REGION AWS_ACCESS_KEY_ID
        AWS_SECRET_ACCESS_KEY AWS_SESSION_TOKEN AWS_EC2_METADATA_SERVICE_ENDPOINT AWS_ENDPOINT_URL_STS AWS_WEB_IDENTITY_TOKEN_FILE
        AWS_CONTAINER_CREDENTIALS_FULL_URI AWS_CONTAINER_CREDENTIALS_RELATIVE_URI AWS_CONTAINER_AUTHORIZATION_TOKEN
        AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE HTTP_PROXY http_proxy HTTPS_PROXY https_proxy NO_PROXY no_proxy WIF_TEST_TOKEN
      ].freeze

      def setup
        super
        @saved_env = ENV_NAMES.to_h { |name| [name, ENV.fetch(name, nil)] }
        ENV_NAMES.each { |name| ENV.delete(name) }
        @dir = Dir.mktmpdir('wif-test')
        @saved_sleeper = Exchanger.sleeper
        @saved_callback_timeout = Exchanger.callback_timeout
        Clock.reset
        @webmock_allowed = nil
        return unless defined?(::WebMock)

        @webmock_allowed = ::WebMock::Config.instance.allow_net_connect
        ::WebMock.allow_net_connect!
      end

      def teardown
        @saved_env.each { |name, value| value.nil? ? ENV.delete(name) : ENV[name] = value }
        FileUtils.rm_rf(@dir)
        Exchanger.sleeper = @saved_sleeper
        Exchanger.callback_timeout = @saved_callback_timeout
        Clock.monotonic = nil
        Clock.wall = nil
        Clock.reset
        ::WebMock.disable_net_connect! if defined?(::WebMock) && !@webmock_allowed
        super
      end

      def set_clock(seconds)
        path = File.join(@dir, 'clock')
        File.write(path, seconds.to_s)
        ENV['ELEVENLABS_TEST_CLOCK_PATH'] = path
      end
    end
  end
end

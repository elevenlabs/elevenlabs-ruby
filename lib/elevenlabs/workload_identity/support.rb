# frozen_string_literal: true

require 'ipaddr'
require 'json'
require 'net/http'
require 'openssl'
require 'timeout'
require 'uri'

module Elevenlabs
  module WorkloadIdentity
    # @api private
    module Env
      module_function

      # The variable's value, or nil when it is unset or empty.
      def get(name)
        value = ENV.fetch(name, nil)
        value.nil? || value.empty? ? nil : value
      end
    end

    # @api private
    module Urls
      module_function

      def loopback?(host)
        h = host.to_s
        h = h[1..-2] if h.start_with?('[') && h.end_with?(']')
        return true if h.casecmp?('localhost')

        ip = IPAddr.new(h)
        ip = ip.native if ip.ipv4_mapped?
        ip.loopback?
      rescue IPAddr::Error
        false
      end

      # [scheme, host, port] with ws/wss mapped to http/https, or nil.
      def origin(url)
        uri = URI.parse(url.to_s)
        scheme = { 'ws' => 'http', 'wss' => 'https' }.fetch(uri.scheme.to_s.downcase, uri.scheme.to_s.downcase)
        host = uri.host.to_s.downcase
        return nil unless %w[http https].include?(scheme) && !host.empty?

        port = uri.port || (scheme == 'https' ? 443 : 80)
        [scheme, host, port]
      rescue URI::Error
        nil
      end

      def https_or_loopback?(url)
        o = url.nil? ? nil : origin(url)
        !o.nil? && (o[0] == 'https' || loopback?(o[1]))
      end

      def require_https_or_loopback(url, what)
        raise Error.config_invalid("#{what} must be https (plain http only on loopback)") unless https_or_loopback?(url)
      end

      def same_origin?(a, b)
        x = origin(a)
        !x.nil? && x == origin(b)
      end

      # Sets query parameters, replacing ones of the same name and keeping the rest.
      def with_query(url, params)
        url, hash, fragment = url.partition('#')
        url, _, query = url.partition('?')
        kept = query.split('&').reject do |pair|
          params.key?(URI.decode_www_form_component(pair.split('=', 2).first.to_s))
        end
        kept += params.map { |name, value| "#{escape(name)}=#{escape(value)}" }
        "#{url}?#{kept.join('&')}#{hash}#{fragment}"
      end

      def escape(value)
        URI.encode_uri_component(value.to_s)
      end
    end

    # @api private
    module Files
      module_function

      # At most `limit` bytes of the file, or nil when it can't be read.
      def read_at_most(path, limit)
        File.open(path, 'rb') { |f| f.read(limit) || '' }
      rescue SystemCallError, IOError
        nil
      end

      def reason(path)
        return 'no such file or directory' unless File.exist?(path)
        return 'permission denied' unless File.readable?(path)

        'unreadable'
      end
    end

    # @api private
    module Clock
      TEST_CLOCK_ENV = 'ELEVENLABS_TEST_CLOCK_PATH'
      RESYNC_SECONDS = 1.0
      LOCK = Mutex.new

      class << self
        attr_accessor :monotonic, :wall

        def test_clock_active?
          !Env.get(TEST_CLOCK_ENV).nil?
        end

        def now
          path = Env.get(TEST_CLOCK_ENV)
          return suspend_aware_now if path.nil?

          begin
            text = File.read(path)
          rescue SystemCallError, IOError
            raise Error.config_invalid("test clock #{path} is unreadable (#{Files.reason(path)})")
          end
          value = Float(text.strip, exception: false)
          raise Error.config_invalid("test clock #{path} is not a number") if value.nil? || !value.finite?

          value
        end

        # Elapsed time since a baseline: the larger of the monotonic and wall-clock times, never going back.
        def suspend_aware_now
          LOCK.synchronize do
            mono = monotonic ? monotonic.call : Process.clock_gettime(Process::CLOCK_MONOTONIC)
            wall_now = wall ? wall.call : Time.now.to_f
            unless @started
              @started = true
              @base_mono = @last = @base_value = mono
              @base_wall = wall_now
              return mono
            end
            since_mono = mono - @base_mono
            since_wall = wall_now - @base_wall
            value = [@base_value + [since_mono, since_wall, 0.0].max, @last].max
            if (since_wall - since_mono).abs > RESYNC_SECONDS
              @base_mono = mono
              @base_wall = wall_now
              @base_value = value
            end
            @last = value
          end
        end

        def reset
          LOCK.synchronize { @started = false }
        end
      end
    end

    # @api private
    class HttpFailure < StandardError; end

    # @api private
    # Net::HTTP with no redirects, an overall deadline and a read cap.
    module Http
      TIMEOUTS = [::Net::OpenTimeout, ::Net::ReadTimeout, ::Net::WriteTimeout, ::IO::TimeoutError, ::Timeout::Error].freeze
      Response = Struct.new(:status, :body, :retry_after)
      class Stop < StandardError
      end

      module_function

      def request(method, url, timeout:, max_bytes:, headers: {}, body: nil, no_proxy: false)
        uri = URI.parse(url)
        deadline = monotonic + timeout
        http = no_proxy ? ::Net::HTTP.new(uri.hostname, uri.port, nil) : ::Net::HTTP.new(uri.hostname, uri.port)
        http.use_ssl = uri.scheme == 'https'
        http.verify_mode = OpenSSL::SSL::VERIFY_PEER if http.use_ssl?
        http.max_retries = 0
        http.open_timeout = http.read_timeout = http.write_timeout = timeout
        req = ::Net::HTTPGenericRequest.new(method, !body.nil?, true, uri.request_uri)
        headers.each { |name, value| req[name] = value }
        req.body = body unless body.nil?
        req['Content-Length'] = '0' if body.nil? && %w[POST PUT].include?(method)
        received = String.new(encoding: Encoding::BINARY)
        status = nil
        retry_after = nil
        begin
          # Net::HTTP's per-read timeouts restart on every byte; this bounds the whole request.
          ::Timeout.timeout(timeout) do
            http.start do |conn|
              conn.request(req) do |res|
                status = res.code.to_i
                retry_after = res['Retry-After']
                res.read_body do |chunk|
                  raise ::Net::ReadTimeout if monotonic > deadline

                  room = max_bytes - received.bytesize
                  received << chunk.byteslice(0, [room, 0].max)
                  raise Stop if chunk.bytesize > room
                end
              end
            end
          end
        rescue Stop
          nil
        rescue *TIMEOUTS
          raise HttpFailure, 'timed out'
        rescue StandardError
          raise HttpFailure, 'request failed'
        end
        Response.new(status, received.force_encoding(Encoding::UTF_8), retry_after)
      end

      def monotonic
        Process.clock_gettime(Process::CLOCK_MONOTONIC)
      end
    end

    # @api private
    module SourceHttp
      MAX_SOURCE_TOKEN_BYTES = 16 * 1024
      MAX_SOURCE_ANSWER_BYTES = 64 * 1024
      SOURCE_REQUEST_TIMEOUT = 5.0

      module_function

      def send(method, url, headers, body, metadata:, where:, what:)
        response = Http.request(method, url, headers: headers, body: body, timeout: SOURCE_REQUEST_TIMEOUT,
                                             max_bytes: MAX_SOURCE_ANSWER_BYTES, no_proxy: metadata)
        raise Error.source_unavailable("#{what} answered HTTP #{response.status}") unless response.status == 200

        response.body
      rescue HttpFailure => e
        raise Error.source_unavailable("#{where}: #{e.message}")
      end

      def decode(data)
        JSON.parse(data)
      rescue JSON::ParserError, TypeError, EncodingError
        nil
      end

      def json_string(data, field)
        value = decode(data)
        value.is_a?(Hash) && value[field].is_a?(String) ? value[field] : nil
      end

      def check_jws(where, value)
        token = value.to_s.strip
        raise Error.source_unavailable("#{where} returned a token over 16 KB") if token.bytesize > MAX_SOURCE_TOKEN_BYTES

        parts = token.split('.', -1)
        raise Error.source_unavailable("#{where} did not return a single JWS") unless parts.length == 3 && parts.all? { |p| base64url?(p) }

        token
      end

      def base64url?(part)
        !part.empty? && part.match?(/\A[A-Za-z0-9_-]+\z/) && part.length % 4 != 1
      end
    end
  end
end

# frozen_string_literal: true

require 'json'

module Elevenlabs
  module WorkloadIdentity
    # @api private
    module Hooks
      USED = :elevenlabs_wif_used
      HANDSHAKE = :elevenlabs_wif_handshake
      INVALID_WIF_TOKEN = 'invalid_wif_token'
      MAX_UNAUTHORIZED_PEEK = 64 * 1024
      MAX_WATCHED_MESSAGE = 4 * 1024

      Used = Struct.new(:manager, :token)
      Handshake = Struct.new(:auth, :wants_token)

      module_function

      def invalid_wif_token?(used, status, body)
        return false if used.nil? || status.to_i != 401 || body.nil? || body.bytesize > MAX_UNAUTHORIZED_PEEK

        fields = SourceHttp.decode(body)
        fields.is_a?(Hash) && fields['detail'].is_a?(Hash) && fields['detail']['status'] == INVALID_WIF_TOKEN
      end

      def auth_error?(text)
        return false if text.bytesize > MAX_WATCHED_MESSAGE || !text.include?('auth_error')

        message = SourceHttp.decode(text)
        message.is_a?(Hash) && message['message_type'] == 'auth_error'
      end

      # Runs the block with a fresh per-thread slot for the token a request used; returns [result, used].
      def capture
        previous = Thread.current[USED]
        Thread.current[USED] = nil
        result = yield
        [result, Thread.current[USED]]
      ensure
        Thread.current[USED] = previous
      end

      def strip_api_key(headers)
        headers.reject { |name, _| name.to_s.casecmp?('xi-api-key') }
      end
    end

    # @api private
    # Adds `workload_identity:` and `logger:` to Elevenlabs::Client.new.
    module ClientHook
      def initialize(workload_identity: nil, logger: nil, **options)
        auth = Auth.resolve(credentials: workload_identity, api_key: options[:api_key], base_url: options[:base_url], logger: logger)
        options[:api_key] = nil if auth
        super(**options)
        @raw_client.workload_identity = auth if auth
      end
    end

    # @api private
    # Under WIF: sends the token to the client's origin, never xi-api-key, and retries once on invalid_wif_token.
    module RawClientHook
      def workload_identity=(auth)
        @workload_identity = auth
        @default_headers.delete_if { |name, _| name.to_s.casecmp?('xi-api-key') }
      end

      def send(request)
        return super unless @workload_identity

        response, used = Hooks.capture { super(request) }
        return response unless Hooks.invalid_wif_token?(used, response.code, response.body)

        used.manager.invalidate(used.token)
        response, used = Hooks.capture { super(request) }
        return response unless Hooks.invalid_wif_token?(used, response.code, response.body)

        used.manager.invalidate(used.token)
        raise Error.token_rejected('the API rejected a fresh token')
      end

      def stream(request, headers: {}, retryable: true, &block)
        return super unless @workload_identity

        rounds = 0
        loop do
          rejected = nil
          Hooks.capture do
            super(request, headers: headers, retryable: retryable) do |response|
              used = Thread.current[Hooks::USED]
              if used && response.code.to_i == 401 && Hooks.invalid_wif_token?(used, 401, response.read_body)
                rejected = used
              else
                yield(response)
              end
            end
          end
          break if rejected.nil?

          rejected.manager.invalidate(rejected.token)
          raise Error.token_rejected('the API rejected a fresh token') if (rounds += 1) == 2
        end
      end

      def websocket_headers
        return super unless @workload_identity

        Thread.current[Hooks::HANDSHAKE] = Hooks::Handshake.new(@workload_identity, false)
        Hooks.strip_api_key(super)
      end

      def websocket_credentials
        return super unless @workload_identity

        Thread.current[Hooks::HANDSHAKE]&.wants_token = true
        {}
      end

      private

      def build_http_request(url:, method:, headers: {}, body: nil)
        request = super
        return request unless @workload_identity

        request.delete('xi-api-key')
        manager = @workload_identity.manager_for(url)
        if manager
          Urls.require_https_or_loopback(url.to_s, 'the request URL')
          token = manager.get
          request['Authorization'] = "Bearer #{token}"
          Thread.current[Hooks::USED] = Hooks::Used.new(manager, token)
        else
          Thread.current[Hooks::USED] = nil
        end
        request
      end
    end

    # @api private
    # Adds the token to a handshake to the client's origin and drops it on an auth_error message.
    module ConnectionHook
      private

      # Builds the headers, and so fetches the token, before the connect deadline starts.
      def establish
        @wif_prefetched = handshake_headers
        super
      ensure
        @wif_prefetched = nil
      end

      def handshake_headers
        prefetched = @wif_prefetched
        @wif_prefetched = nil
        return prefetched if prefetched

        previous = Thread.current[Hooks::HANDSHAKE]
        Thread.current[Hooks::HANDSHAKE] = nil
        headers = super
        context = Thread.current[Hooks::HANDSHAKE]
        @wif_used = nil
        return headers if context.nil?

        begin
          wif_headers(headers, context)
        rescue StandardError
          fail_connecting
          raise
        end
      ensure
        Thread.current[Hooks::HANDSHAKE] = previous
      end

      def wif_headers(headers, context)
        headers = Hooks.strip_api_key(headers)
        name = headers.keys.find { |key| key.casecmp?('Authorization') }
        return headers.except(name) if name && headers[name].to_s.strip.empty?
        return headers if name || !context.wants_token

        manager = context.auth.manager_for(@url)
        return headers if manager.nil?

        Urls.require_https_or_loopback(@url, 'the request URL')
        token = manager.get
        @wif_used = Hooks::Used.new(manager, token)
        headers.merge('Authorization' => "Bearer #{token}")
      end

      def message_event(data)
        event = super
        used = @wif_used
        used.manager.invalidate(used.token) if used && event.first == :text && Hooks.auth_error?(event.last)
        event
      end
    end
  end
end

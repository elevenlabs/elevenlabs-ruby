# frozen_string_literal: true

require_relative 'wif_test_case'
require_relative 'fake_api'

module Elevenlabs
  module WorkloadIdentity
    class ClientTest < WifTestCase
      def setup
        super
        @api = FakeApi.new
        @logger = RecordingLogger.new
      end

      def teardown
        @api.stop
        super
      end

      def client(**options)
        Elevenlabs::Client.new(base_url: @api.url, max_retries: 0, logger: @logger, **options)
      end

      def wif_client(**options)
        client(workload_identity: @api.credentials, **options)
      end

      def test_requests_carry_the_bearer_token_and_no_api_key
        ENV['ELEVENLABS_API_KEY'] = 'env-key'
        wif_client.user.get(request_options: { additional_headers: { 'xi-api-key' => 'call-key' } })
        request = @api.api_requests.last

        assert_equal 'Bearer tok-1', request.header('authorization')
        assert_nil request.header('xi-api-key')
      end

      def test_the_exchange_sends_the_rfc8693_form_without_credentials
        client(workload_identity: @api.credentials(scope: 'user_read tts')).user.get
        exchange = @api.exchange_requests.first
        form = exchange.form

        assert_equal 'urn:ietf:params:oauth:grant-type:token-exchange', form['grant_type']
        assert_equal FakeApi.jwt, form['subject_token']
        assert_equal 'urn:ietf:params:oauth:token-type:jwt', form['subject_token_type']
        assert_equal FakeApi::POOL, form['audience']
        assert_equal FakeApi::RESOURCE, form['resource']
        assert_equal 'user_read tts', form['scope']
        assert_nil exchange.header('authorization')
        assert_nil exchange.header('xi-api-key')
      end

      def test_the_token_is_cached
        c = wif_client
        2.times { c.user.get }

        assert_equal 1, @api.exchanges
        assert_equal(['Bearer tok-1'] * 2, @api.api_requests.map { |r| r.header('authorization') })
      end

      def test_concurrent_requests_share_one_exchange
        c = wif_client
        Array.new(8) { Thread.new { c.user.get } }.each(&:join)

        assert_equal 1, @api.exchanges
      end

      def test_an_invalid_wif_token_401_retries_once_with_a_fresh_token
        @api.api_answers = [[401, {}, FakeApi::INVALID]]
        wif_client.user.get

        assert_equal 2, @api.exchanges
        assert_equal(['Bearer tok-1', 'Bearer tok-2'], @api.api_requests.map { |r| r.header('authorization') })
      end

      def test_a_rejected_fresh_token_is_token_rejected_and_not_resent
        @api.api_answers = [[401, {}, FakeApi::INVALID], [401, {}, FakeApi::INVALID]]
        c = wif_client
        error = assert_raises(Error) { c.user.get }
        assert_equal Error::TOKEN_REJECTED, error.category
        assert_equal 'ElevenLabs WIF token_rejected: the API rejected a fresh token', error.message
        c.user.get

        assert_equal 3, @api.exchanges
        assert_equal 'Bearer tok-3', @api.api_requests.last.header('authorization')
      end

      def test_another_401_is_not_retried
        @api.api_answers = [[401, {}, { 'detail' => { 'status' => 'invalid_api_key' } }]]
        error = assert_raises(::Elevenlabs::Errors::UnauthorizedError) { wif_client.user.get }
        assert_equal 401, error.code
        assert_equal 1, @api.exchanges
        assert_equal 1, @api.api_requests.length
      end

      def test_a_streaming_request_retries_an_invalid_wif_token_401
        @api.api_answers = [[401, {}, FakeApi::INVALID], [200, { 'Content-Type' => 'audio/mpeg' }, 'audio']]
        chunks = wif_client.text_to_speech.stream(voice_id: 'v1', text: 'hi').to_a

        assert_equal 'audio', chunks.join
        assert_equal(['Bearer tok-1', 'Bearer tok-2'], @api.api_requests.map { |r| r.header('authorization') })
      end

      def test_a_streaming_request_with_a_rejected_fresh_token_is_token_rejected
        @api.api_answers = [[401, {}, FakeApi::INVALID], [401, {}, FakeApi::INVALID]]
        error = assert_raises(Error) { wif_client.text_to_speech.stream(voice_id: 'v1', text: 'hi').to_a }
        assert_equal Error::TOKEN_REJECTED, error.category
      end

      def test_another_origin_gets_no_credential
        other = FakeApi.new
        wif_client.user.get(request_options: { base_url: other.url })
        request = other.api_requests.last

        assert_nil request.header('authorization')
        assert_nil request.header('xi-api-key')
        assert_equal 0, @api.exchanges + other.exchanges
      ensure
        other&.stop
      end

      def test_a_plain_http_base_url_off_loopback_is_config_invalid
        error = assert_raises(Error) { Elevenlabs::Client.new(base_url: 'http://api.example.test', workload_identity: @api.credentials) }
        assert_equal 'ElevenLabs WIF config_invalid: the client base URL must be https (plain http only on loopback)', error.message
        assert_empty @api.server.requests
      end

      def test_an_api_key_and_workload_identity_together_are_config_invalid
        error = assert_raises(Error) { client(api_key: 'key', workload_identity: @api.credentials) }
        assert_equal 'ElevenLabs WIF config_invalid: pass either an API key or workload identity credentials, not both', error.message
      end

      def test_an_api_key_equal_to_the_env_key_still_conflicts
        ENV['ELEVENLABS_API_KEY'] = 'env-key'
        assert_raises(Error) { client(api_key: 'env-key', workload_identity: @api.credentials) }
      end

      def test_an_explicit_api_key_is_sent_without_an_exchange
        ENV['ELEVENLABS_WIF_CONFIG'] = write_config
        client(api_key: 'arg-key').user.get

        assert_equal 'arg-key', @api.api_requests.last.header('xi-api-key')
        assert_equal 0, @api.exchanges
        assert_includes @logger.text, 'debug: ElevenLabs credentials: argument'
      end

      def test_the_api_key_env_wins_over_the_wif_config_env
        ENV['ELEVENLABS_API_KEY'] = 'env-key'
        ENV['ELEVENLABS_WIF_CONFIG'] = write_config
        client.user.get

        assert_equal 'env-key', @api.api_requests.last.header('xi-api-key')
        assert_equal 0, @api.exchanges
        assert_includes @logger.text, 'debug: ElevenLabs credentials: env ELEVENLABS_API_KEY'
        assert_includes @logger.text, 'warn: ELEVENLABS_API_KEY is set, so ELEVENLABS_WIF_CONFIG is ignored'
      end

      def test_the_wif_config_env_is_used_when_nothing_else_is
        path = write_config
        ENV['ELEVENLABS_WIF_CONFIG'] = path
        client.user.get

        assert_equal 'Bearer tok-1', @api.api_requests.last.header('authorization')
        assert_includes @logger.text, "debug: ElevenLabs credentials: WIF config #{path} (pool #{FakeApi::POOL})"
        assert_includes @logger.text, 'debug: ElevenLabs WIF exchange succeeded: scope=user_read expires_in=3600'
      end

      def test_without_credentials_nothing_changes
        client.user.get
        request = @api.api_requests.last

        assert_nil request.header('authorization')
        assert_nil request.header('xi-api-key')
      end

      def test_a_websocket_handshake_carries_the_token_and_no_api_key
        ENV['ELEVENLABS_API_KEY'] = 'env-key'
        c = wif_client
        c.user.get
        c.speech_to_text.realtime(model_id: 'm').close
        handshake = @api.api_requests.last

        assert_equal 'websocket', handshake.header('upgrade')
        assert_equal 'Bearer tok-1', handshake.header('authorization')
        assert_nil handshake.header('xi-api-key')
        assert_equal 1, @api.exchanges
      end

      def test_an_auth_error_message_drops_the_handshake_token
        @api.ws_frames = [JSON.generate('message_type' => 'auth_error', 'error' => 'invalid')]
        c = wif_client
        socket = c.speech_to_text.realtime(model_id: 'm')

        refute_nil socket.recv(timeout: 5)
        socket.close
        c.user.get

        assert_equal 2, @api.exchanges
        assert_equal 'Bearer tok-2', @api.api_requests.last.header('authorization')
      end

      def test_another_text_message_keeps_the_token
        @api.ws_frames = [JSON.generate('message_type' => 'error', 'error' => 'not an auth_error')]
        c = wif_client
        socket = c.speech_to_text.realtime(model_id: 'm')

        refute_nil socket.recv(timeout: 5)
        socket.close
        c.user.get

        assert_equal 1, @api.exchanges
      end

      def test_a_callers_authorization_on_a_handshake_is_kept_without_an_exchange
        wif_client.speech_to_text.realtime(model_id: 'm', request_options: { additional_headers: { 'Authorization' => 'Bearer mine' } }).close

        assert_equal 'Bearer mine', @api.api_requests.last.header('authorization')
        assert_equal 0, @api.exchanges
      end

      def test_an_empty_authorization_on_a_handshake_sends_no_credential
        wif_client.speech_to_text.realtime(model_id: 'm', request_options: { additional_headers: { 'Authorization' => '' } }).close
        handshake = @api.api_requests.last

        refute handshake.headers.key?('authorization')
        assert_nil handshake.header('xi-api-key')
        assert_equal 0, @api.exchanges
      end

      def test_a_websocket_to_another_origin_gets_no_token
        other = FakeApi.new
        wif_client.speech_to_text.realtime(model_id: 'm', request_options: { base_url: other.url }).close

        assert_nil other.api_requests.last.header('authorization')
        assert_equal 0, @api.exchanges + other.exchanges
      ensure
        other&.stop
      end

      def test_the_token_exchange_does_not_count_against_the_connect_timeout
        @api.exchange_answer = ->(n, _r) do
          sleep(0.5)
          [200, {}, { 'access_token' => "tok-#{n}", 'issued_token_type' => 'urn:ietf:params:oauth:token-type:access_token',
                      'token_type' => 'Bearer', 'expires_in' => 3600 }]
        end
        wif_client.speech_to_text.realtime(model_id: 'm', connect_timeout: 0.3).close

        assert_equal 'Bearer tok-1', @api.api_requests.last.header('authorization')
      end

      def test_a_failed_handshake_exchange_raises_the_wif_error
        @api.exchange_answer = ->(_n, _r) { [403, {}, {}] }
        error = assert_raises(Error) { wif_client.speech_to_text.realtime(model_id: 'm') }
        assert_equal 'ElevenLabs WIF exchange_unavailable: HTTP 403', error.message
        assert_empty @api.api_requests
      end

      def test_no_secret_reaches_the_logs
        ENV['ELEVENLABS_TEST_CLOCK_PATH'] = nil
        wif_client.user.get

        refute_includes @logger.text, FakeApi.jwt
        refute_includes @logger.text, 'tok-1'
      end

      private

      def write_config
        File.write(File.join(@dir, 'token'), FakeApi.jwt)
        path = File.join(@dir, 'wif.json')
        File.write(path, JSON.generate('type' => 'elevenlabs_workload_identity_federation', 'version' => 1, 'pool' => FakeApi::POOL,
                                       'resource' => FakeApi::RESOURCE, 'token_source' => { 'type' => 'file', 'path' => 'token' }))
        path
      end
    end
  end
end

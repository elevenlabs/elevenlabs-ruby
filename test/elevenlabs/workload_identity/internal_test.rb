# frozen_string_literal: true

require 'socket'
require_relative 'wif_test_case'
require_relative 'fake_api'

module Elevenlabs
  module WorkloadIdentity
    class InternalTest < WifTestCase
      POOL = FakeApi::POOL
      RESOURCE = FakeApi::RESOURCE
      JWT = FakeApi.jwt

      def setup
        super
        @waits = []
        Exchanger.sleeper = ->(seconds) { @waits << seconds }
        @servers = []
      end

      def teardown
        @servers.each(&:stop)
        super
      end

      def serve(&handler)
        LoopbackServer.new(&handler).tap { |server| @servers << server }
      end

      def config(fields = {}, source = { 'type' => 'file', 'path' => 'token' })
        JSON.generate({ 'type' => 'elevenlabs_workload_identity_federation', 'version' => 1, 'pool' => POOL, 'resource' => RESOURCE,
                        'token_source' => source }.merge(fields))
      end

      def config_error(text)
        error = assert_raises(Error) { Credentials.from_config(text) }
        assert_equal Error::CONFIG_INVALID, error.category
        error.message.delete_prefix('ElevenLabs WIF config_invalid: ')
      end

      def source_error(source)
        error = assert_raises(Error) { Exchanger.new('https://unused.test', credentials(source)).fetch_source_token }
        assert_equal Error::SOURCE_TOKEN_UNAVAILABLE, error.category
        error
      end

      def credentials(source) = Credentials.new(pool: POOL, resource: RESOURCE, token_source: source)

      def exchanger(base, source = -> { JWT }) = Exchanger.new(base, credentials(source))

      def token_answer(expires_in = 3600, extra = {})
        [200, {}, { 'access_token' => 'tok', 'issued_token_type' => 'urn:ietf:params:oauth:token-type:access_token',
                    'token_type' => 'Bearer', 'expires_in' => expires_in }.merge(extra)]
      end

      # Config

      def test_config_errors
        assert_equal 'the config is not valid JSON', config_error('{')
        assert_equal 'the config must be a JSON object', config_error('[]')
        assert_equal 'unknown field config.extra', config_error(config('zeta' => 1, 'extra' => 1))
        assert_equal 'type must be elevenlabs_workload_identity_federation', config_error(config('type' => 'x'))
        assert_equal 'version must be 1', config_error(config('version' => '1'))
        assert_equal 'pool must start with urn:elevenlabs-xi:workload_identity_federation:', config_error(config('pool' => 'p'))
        assert_equal 'resource must start with urn:elevenlabs-xi:api_key:', config_error(config('resource' => 'urn:elevenlabs-xi:api_key:'))
        assert_equal 'scope must be a non-empty string', config_error(config('scope' => ''))
        assert_equal 'token_source is required', config_error(config('token_source' => nil))
        assert_equal 'token_source.type must be one of aws, azure, env, file, gcp, github_actions', config_error(config({}, { 'type' => 'x' }))
        assert_equal 'unknown field token_source.audience', config_error(config({}, { 'type' => 'file', 'path' => 'p', 'audience' => 'a' }))
        assert_equal 'token_source.path is required', config_error(config({}, { 'type' => 'file' }))
        assert_equal 'token_source.format must be text or json', config_error(config({}, { 'type' => 'file', 'path' => 'p', 'format' => 'xml' }))
        assert_equal 'token_source.json_field is required', config_error(config({}, { 'type' => 'file', 'path' => 'p', 'format' => 'json' }))
        assert_equal 'token_source.name is required', config_error(config({}, { 'type' => 'env' }))
      end

      def test_from_file_errors_and_relative_paths
        missing = File.join(@dir, 'missing.json')
        error = assert_raises(Error) { Credentials.from_file(missing) }
        assert_equal "ElevenLabs WIF config_invalid: cannot read #{missing}: no such file or directory", error.message
        bad = File.join(@dir, 'bad.json')
        File.write(bad, 'nope')
        error = assert_raises(Error) { Credentials.from_file(bad) }
        assert_equal "ElevenLabs WIF config_invalid: #{bad} is not valid JSON", error.message
        path = File.join(@dir, 'wif.json')
        File.write(path, config)
        credentials = Credentials.from_file(path)

        assert_equal File.join(File.realpath(@dir), 'token'), File.join(File.realpath(File.dirname(credentials.token_source.path)), 'token')
        assert_equal "WIF config #{path}", credentials.origin
      end

      def test_built_in_sources_default_their_audience_to_the_pool
        credentials = Credentials.from_config(config({}, { 'type' => 'gcp' }))

        assert_equal POOL, credentials.token_source.audience
        assert_equal POOL, credentials(TokenSources.aws).token_source.audience
        assert_equal 'aud', credentials(TokenSources.github_actions(audience: 'aud')).token_source.audience
      end

      # Exchange

      def test_a_400_is_exchange_rejected_with_the_source_token_redacted
        server = serve { |_r| [400, {}, { 'error' => 'invalid_grant', 'error_description' => "bad token #{JWT}" }] }
        error = assert_raises(Error) { exchanger(server.url).exchange }
        assert_equal Error::EXCHANGE_REJECTED, error.category
        assert_equal 'invalid_grant', error.oauth_error
        assert_equal 'bad token [redacted]', error.oauth_error_description
        assert_equal 'ElevenLabs WIF token exchange rejected (invalid_grant): bad token [redacted] ' \
                     "Source token: iss=https://issuer.test aud=#{POOL} sub=workload-1", error.message
        assert_empty @waits
      end

      def test_a_non_json_400_is_still_a_rejection
        server = serve { |_r| [400, {}, 'nope'] }
        error = assert_raises(Error) { exchanger(server.url).exchange }
        assert_match(/\AElevenLabs WIF token exchange rejected \(None\): None Source token:/, error.message)
      end

      def test_429_waits_follow_retry_after_capped_at_10_s
        answers = [[429, { 'Retry-After' => '30' }, {}], [429, { 'Retry-After' => '2' }, {}], [429, {}, {}], token_answer]
        server = serve { |_r| answers.shift }

        assert_equal 'tok', exchanger(server.url).exchange.access_token
        assert_equal [10.0, 2.0], @waits.first(2)
        assert_in_delta 4.0, @waits[2], 0.81
      end

      def test_429_retries_run_out
        server = serve { |_r| [429, {}, {}] }
        error = assert_raises(Error) { exchanger(server.url).exchange }
        assert_equal 'ElevenLabs WIF exchange_unavailable: rate limited (HTTP 429)', error.message
        assert_equal 3, @waits.length
      end

      def test_5xx_is_retried_twice
        server = serve { |_r| [503, {}, {}] }
        error = assert_raises(Error) { exchanger(server.url).exchange }
        assert_equal 'ElevenLabs WIF exchange_unavailable: HTTP 503', error.message
        assert_equal 3, server.requests.length
        assert_in_delta 0.5, @waits[0], 0.11
        assert_in_delta 1.0, @waits[1], 0.21
      end

      def test_another_status_fails_at_once
        server = serve { |_r| [403, {}, {}] }
        assert_raises(Error) { exchanger(server.url).exchange }
        assert_equal 1, server.requests.length
        assert_empty @waits
      end

      def test_a_200_needs_every_required_field
        [{ 'access_token' => '' }, { 'expires_in' => 0 }, { 'expires_in' => '60' }, { 'issued_token_type' => nil }, { 'token_type' => {} }].each do |change|
          server = serve { |_r| token_answer.tap { |a| a[2] = a[2].merge(change).compact } }
          error = assert_raises(Error, change.inspect) { exchanger(server.url).exchange }
          assert_equal 'ElevenLabs WIF exchange_unavailable: malformed 200 response', error.message
        end
        server = serve { |_r| token_answer }

        assert_equal '', exchanger(server.url).exchange.scope
      end

      def test_only_a_bearer_token_type_is_accepted
        server = serve { |_r| token_answer(3600, 'token_type' => 'MAC') }
        error = assert_raises(Error) { exchanger(server.url).exchange }
        assert_equal 'ElevenLabs WIF exchange_unavailable: unsupported token_type MAC', error.message
        server = serve { |_r| token_answer(3600, 'token_type' => 'bearer') }

        assert_equal 'tok', exchanger(server.url).exchange.access_token
      end

      def test_an_exchange_answer_over_1_mb_is_malformed
        server = serve { |_r| [200, {}, JSON.generate(token_answer[2]).sub('{', "{\"pad\":\"#{'x' * (1 << 20)}\",")] }
        error = assert_raises(Error) { exchanger(server.url).exchange }
        assert_equal 'ElevenLabs WIF exchange_unavailable: malformed 200 response', error.message
      end

      def test_one_deadline_covers_slowly_trickled_headers
        server = TCPServer.new('127.0.0.1', 0)
        stop = false
        thread = Thread.new do
          client = server.accept
          client.readpartial(4096)
          "HTTP/1.1 200 OK\r\nX-Slow: #{'a' * 100}".each_char do |c|
            break if stop

            client.write(c)
            sleep 0.05
          end
        rescue StandardError
          nil
        ensure
          client&.close
        end
        started = Http.monotonic
        error = assert_raises(HttpFailure) do
          Http.request('GET', "http://127.0.0.1:#{server.addr[1]}/", timeout: 0.5, max_bytes: 1024)
        end
        assert_equal 'timed out', error.message
        assert_operator Http.monotonic - started, :<, 1.5
      ensure
        stop = true
        thread&.join(2)
        server&.close
      end

      def test_the_exchange_does_not_follow_redirects
        target = serve { |_r| token_answer }
        server = serve { |_r| [307, { 'Location' => "#{target.url}/v1/oidc/token" }, ''] }
        error = assert_raises(Error) { exchanger(server.url).exchange }
        assert_equal 'ElevenLabs WIF exchange_unavailable: HTTP 307', error.message
        assert_empty target.requests
      end

      def test_a_permanent_source_error_is_not_retried
        error = assert_raises(Error) { exchanger('https://unused.test', TokenSources.env('WIF_TEST_TOKEN')).exchange }
        assert_equal 'ElevenLabs WIF source_token_unavailable: WIF_TEST_TOKEN is unset or empty', error.message
        assert_empty @waits
      end

      def test_a_failing_callback_is_retried
        calls = 0
        error = assert_raises(Error) { exchanger('https://unused.test', -> { (calls += 1) && raise('boom') }).exchange }
        assert_equal 'ElevenLabs WIF source_token_unavailable: callback source returned an error', error.message
        assert_equal 3, calls
      end

      def test_a_slow_callback_times_out
        Exchanger.callback_timeout = 0.05
        error = assert_raises(Error) { exchanger('https://unused.test', -> { sleep(1) && JWT }).fetch_source_token }
        assert_equal 'ElevenLabs WIF source_token_unavailable: callback source did not answer within 0.05 s', error.message
      end

      def test_a_hung_callback_is_not_called_again_until_it_returns
        Exchanger.callback_timeout = 0.05
        release = Queue.new
        calls = 0
        callback = -> do
          calls += 1
          release.pop
          JWT
        end
        credentials = credentials(callback)

        2.times { assert_raises(Error) { Exchanger.new('https://unused.test', credentials).exchange } }
        assert_equal 1, calls
        release << :go
        sleep(0.05)
        release << :go

        assert_equal JWT, Exchanger.new('https://unused.test', credentials).fetch_source_token
        assert_equal 2, calls
      end

      def test_a_non_jws_source_token_is_refused
        assert_match(/callback source did not return a single JWS/, source_error(-> { 'a.b' }).message)
        assert_match(/callback source returned a token over 16 KB/, source_error(-> { "#{'a' * 16_384}.b.c" }).message)
        assert_match(/callback source returned Integer/, source_error(-> { 1 }).message)
      end

      # Token cache

      def manager(server, logger = RecordingLogger.new)
        TokenManager.new(exchanger(server.url), Log.new(logger))
      end

      def test_the_token_is_refreshed_inside_the_margin
        set_clock(1000)
        n = 0
        server = serve { |_r| token_answer(600).tap { |a| a[2]['access_token'] = "tok-#{n += 1}" } }
        m = manager(server)

        assert_equal 'tok-1', m.get
        set_clock(1299)

        assert_equal 'tok-1', m.get
        set_clock(1301)

        assert_equal 'tok-2', m.get
      end

      def test_a_failed_refresh_keeps_a_token_with_more_than_10_s_left
        set_clock(1000)
        answers = [token_answer(600), [403, {}, {}], [403, {}, {}]]
        server = serve { |_r| answers.shift }
        logger = RecordingLogger.new
        m = manager(server, logger)
        m.get
        set_clock(1589)

        assert_equal 'tok', m.get
        assert_includes logger.text, 'warn: ElevenLabs WIF token refresh failed (exchange_unavailable); using the current token'
        assert_includes logger.text, 'warn: ElevenLabs WIF test clock active: token expiry follows ELEVENLABS_TEST_CLOCK_PATH, not real time'
        set_clock(1591)
        assert_raises(Error) { m.get }
      end

      def test_callers_waiting_on_a_failed_refresh_share_its_outcome
        set_clock(1000)
        n = 0
        server = serve do |_r|
          next token_answer(600) if (n += 1) == 1

          sleep(0.3)
          [403, {}, {}]
        end
        m = manager(server)
        m.get
        set_clock(1400)

        assert_equal ['tok'] * 4, Array.new(4) { Thread.new { m.get } }.map(&:value)
        assert_equal 2, server.requests.length
        set_clock(1595)

        assert_equal 4, Array.new(4) { Thread.new { assert_raises(Error) { m.get } } }.map(&:value).length
        assert_equal 3, server.requests.length
      end

      def test_a_token_expired_on_arrival_is_exchange_unavailable
        set_clock(1000)
        server = serve do |_r|
          set_clock(1120)
          token_answer(60)
        end
        error = assert_raises(Error) { manager(server).get }
        assert_equal 'ElevenLabs WIF exchange_unavailable: the issued token expired before it could be used', error.message
        assert_equal 1, server.requests.length
      end

      def test_expiry_counts_from_when_the_exchange_was_sent
        set_clock(1000)
        calls = 0
        source = -> do
          calls += 1
          set_clock(1100) if calls == 1
          JWT
        end
        n = 0
        server = serve { |_r| token_answer(600).tap { |a| a[2]['access_token'] = "tok-#{n += 1}" } }
        m = TokenManager.new(exchanger(server.url, source), Log.new(nil))
        m.get
        set_clock(1100 + 299)

        assert_equal 'tok-1', m.get
      end

      def test_invalidate_drops_only_the_named_token
        server = serve { |_r| token_answer }
        m = manager(server)
        m.get
        m.invalidate('other')
        m.get

        assert_equal 1, server.requests.length
        m.invalidate('tok')
        m.get

        assert_equal 2, server.requests.length
      end

      def test_the_test_clock_file_must_hold_a_number
        path = File.join(@dir, 'clock')
        File.write(path, 'soon')
        ENV['ELEVENLABS_TEST_CLOCK_PATH'] = path
        error = assert_raises(Error) { Clock.now }
        assert_equal "ElevenLabs WIF config_invalid: test clock #{path} is not a number", error.message
        ENV['ELEVENLABS_TEST_CLOCK_PATH'] = File.join(@dir, 'none')
        error = assert_raises(Error) { Clock.now }
        assert_match(/is unreadable \(no such file or directory\)\z/, error.message)
      end

      # Clock

      def test_the_clock_counts_suspend_and_never_goes_back
        mono = 100.0
        wall = 5000.0
        Clock.monotonic = -> { mono }
        Clock.wall = -> { wall }

        assert_in_delta(100.0, Clock.suspend_aware_now)
        mono += 600
        wall += 600

        assert_in_delta(700.0, Clock.suspend_aware_now)
        wall += 1

        assert_in_delta(701.0, Clock.suspend_aware_now)
        wall -= 2001

        assert_in_delta(701.0, Clock.suspend_aware_now)
        wall += 600

        assert_in_delta(1301.0, Clock.suspend_aware_now)
      end

      def test_frequent_reads_do_not_add_up_rounding
        mono = 0.0
        Clock.monotonic = -> { mono }
        Clock.wall = -> { (mono * 1000).floor / 1000.0 }
        Clock.suspend_aware_now
        10_000.times do
          mono += 0.0001
          Clock.suspend_aware_now
        end

        assert_in_delta 1.0, Clock.suspend_aware_now, 0.002
      end

      # Sources

      def test_file_source
        path = File.join(@dir, 'token')
        error = source_error(TokenSources.file(path))

        assert_equal "ElevenLabs WIF source_token_unavailable: file source #{path}: no such file or directory", error.message
        refute_predicate error, :permanent?
        assert_match(/is not a regular file\z/, source_error(TokenSources.file(@dir)).message)
        File.write(path, 'a' * 16_385)

        assert_match(/file source .* is over 16 KB\z/, source_error(TokenSources.file(path)).message)
        File.write(path, JSON.generate('token' => JWT))

        assert_match(/has no string field value\z/, source_error(TokenSources.file(path, format: 'json', json_field: 'value')).message)
        assert_equal JWT, Exchanger.new('https://x.test', credentials(TokenSources.file(path, format: 'json', json_field: 'token'))).fetch_source_token
        File.write(path, "#{JWT}\n")

        assert_equal JWT, Exchanger.new('https://x.test', credentials(TokenSources.file(path))).fetch_source_token
      end

      def test_env_source_is_permanent_when_unset
        error = source_error(TokenSources.env('WIF_TEST_TOKEN'))

        assert_predicate error, :permanent?
        ENV['WIF_TEST_TOKEN'] = JWT

        assert_equal JWT, exchanger('https://x.test', TokenSources.env('WIF_TEST_TOKEN')).fetch_source_token
      end

      def test_github_actions_source
        error = source_error(TokenSources.github_actions)

        assert_equal 'ElevenLabs WIF source_token_unavailable: ACTIONS_ID_TOKEN_REQUEST_URL and ACTIONS_ID_TOKEN_REQUEST_TOKEN not set', error.message
        assert_predicate error, :permanent?
        ENV['ACTIONS_ID_TOKEN_REQUEST_TOKEN'] = 'gh-token'
        ENV['ACTIONS_ID_TOKEN_REQUEST_URL'] = 'http://example.test/token'

        assert_match(/ACTIONS_ID_TOKEN_REQUEST_URL must be https/, source_error(TokenSources.github_actions).message)
        server = serve { |_r| [200, {}, { 'value' => JWT }] }
        ENV['ACTIONS_ID_TOKEN_REQUEST_URL'] = "#{server.url}/token?api-version=2&audience=old"

        assert_equal JWT, exchanger('https://x.test', TokenSources.github_actions).fetch_source_token
        request = server.requests.last

        assert_equal "/token?api-version=2&audience=#{URI.encode_uri_component(POOL)}", request.path
        assert_equal 'Bearer gh-token', request.header('authorization')
      end

      def test_gcp_source
        ENV['GCE_METADATA_HOST'] = 'evil.test/x'

        assert_match(/GCE_METADATA_HOST is not a host/, source_error(TokenSources.gcp).message)
        server = serve { |_r| [200, {}, JWT] }
        ENV['GCE_METADATA_HOST'] = "127.0.0.1:#{server.port}"

        assert_equal JWT, exchanger('https://x.test', TokenSources.gcp(audience: 'aud')).fetch_source_token
        request = server.requests.last

        assert_equal '/computeMetadata/v1/instance/service-accounts/default/identity?audience=aud&format=full', request.path
        assert_equal 'Google', request.header('metadata-flavor')
      end

      # Ruby never proxies loopback hosts, so these use names a proxy would have to resolve.
      def test_metadata_requests_skip_the_proxy_and_github_uses_it
        proxy = serve { |_r| [502, {}, ''] }
        ENV['http_proxy'] = ENV['HTTP_PROXY'] = ENV['https_proxy'] = ENV['HTTPS_PROXY'] = proxy.url
        ENV['GCE_METADATA_HOST'] = 'metadata.invalid'
        source_error(TokenSources.gcp)

        assert_empty proxy.requests
        ENV['ACTIONS_ID_TOKEN_REQUEST_TOKEN'] = 't'
        ENV['ACTIONS_ID_TOKEN_REQUEST_URL'] = 'https://token.invalid/token'
        source_error(TokenSources.github_actions)

        assert_equal ['CONNECT'], proxy.requests.map(&:verb)
      end

      def test_a_source_answer_is_capped_at_64_kb
        server = serve { |_r| [200, {}, "#{JWT}#{'a' * 70_000}"] }
        ENV['GCE_METADATA_HOST'] = "127.0.0.1:#{server.port}"

        assert_match(/gcp source returned a token over 16 KB|did not return a single JWS/, source_error(TokenSources.gcp).message)
      end

      def test_a_source_does_not_follow_redirects
        target = serve { |_r| [200, {}, JWT] }
        server = serve { |_r| [302, { 'Location' => target.url }, ''] }
        ENV['GCE_METADATA_HOST'] = "127.0.0.1:#{server.port}"

        assert_equal 'ElevenLabs WIF source_token_unavailable: gcp source answered HTTP 302', source_error(TokenSources.gcp).message
        assert_empty target.requests
      end

      def test_azure_source
        ENV['IDENTITY_ENDPOINT'] = 'http://localhost:1'
        error = source_error(TokenSources.azure)

        assert_predicate error, :permanent?
        assert_match(/IDENTITY_ENDPOINT is set: App Service, Functions and Container Apps are not supported by the azure source; use a callback source\z/, error.message)
        server = serve { |_r| [200, {}, { 'access_token' => JWT }] }
        ENV['AZURE_POD_IDENTITY_AUTHORITY_HOST'] = server.url

        assert_equal JWT, exchanger('https://x.test', TokenSources.azure(client_id: 'cid')).fetch_source_token
        request = server.requests.last

        assert_equal "/metadata/identity/oauth2/token?api-version=2018-02-01&resource=#{URI.encode_uri_component(POOL)}&client_id=cid", request.path
        assert_equal 'true', request.header('metadata')
        ENV['AZURE_POD_IDENTITY_AUTHORITY_HOST'] = 'not a url'

        assert_match(/AZURE_POD_IDENTITY_AUTHORITY_HOST is not a URL/, source_error(TokenSources.azure).message)
      end

      def test_aws_rejects_irsa_and_bad_container_uris
        ENV['AWS_WEB_IDENTITY_TOKEN_FILE'] = '/var/run/token'
        error = source_error(TokenSources.aws)

        assert_predicate error, :permanent?
        assert_match(/IRSA is not supported by the aws source; use a file source on that token file\z/, error.message)
        ENV.delete('AWS_WEB_IDENTITY_TOKEN_FILE')
        ENV['AWS_REGION'] = 'us-east-1'
        ['http://evil.test/creds', 'ws://127.0.0.1/creds'].each do |uri|
          ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] = uri

          assert_match(/FULL_URI must be https, loopback, or an ECS or EKS container address/, source_error(TokenSources.aws).message)
        end
        ENV.delete('AWS_CONTAINER_CREDENTIALS_FULL_URI')

        %w[http://169.254.170.2/v1/creds http://169.254.170.23/v1/credentials http://[fd00:ec2::23]/v1/credentials].each do |uri|
          assert_equal uri, AwsSource.require_container_uri(uri)
        end
        ['creds', '@evil.test/x', ':80/x', '/x'].each do |relative|
          ENV['AWS_CONTAINER_CREDENTIALS_RELATIVE_URI'] = relative
          next assert_equal('http://169.254.170.2/x', AwsSource.container_relative_url(relative)) if relative == '/x'

          assert_match(%r{RELATIVE_URI must be a path starting with /}, source_error(TokenSources.aws).message)
        end
      end

      def test_aws_prefers_the_relative_container_uri
        ENV['AWS_REGION'] = 'us-east-1'
        ENV['AWS_CONTAINER_CREDENTIALS_RELATIVE_URI'] = 'relative'
        ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] = 'http://127.0.0.1:9/creds'

        assert_match(%r{RELATIVE_URI must be a path starting with /}, source_error(TokenSources.aws).message)
      end

      def test_aws_container_token_file_comes_first
        ENV['AWS_CONTAINER_AUTHORIZATION_TOKEN'] = 'env-token'

        assert_equal 'env-token', AwsSource.container_authorization
        path = File.join(@dir, 'eks-token')
        File.write(path, " file-token\n")
        ENV['AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE'] = path

        assert_equal 'file-token', AwsSource.container_authorization
        File.write(path, '  ')
        assert_raises(Error) { AwsSource.container_authorization }
        File.write(path, 'a' * 16_385)
        assert_raises(Error) { AwsSource.container_authorization }
      end

      def test_aws_sts_endpoint_must_be_https_without_a_query
        ENV['AWS_REGION'] = 'us-east-1'
        ENV['AWS_ACCESS_KEY_ID'] = 'AKID'
        ENV['AWS_SECRET_ACCESS_KEY'] = 'secret'
        ENV['AWS_ENDPOINT_URL_STS'] = 'http://sts.example.test'

        assert_match(/AWS_ENDPOINT_URL_STS must be https/, source_error(TokenSources.aws).message)
        ENV['AWS_ENDPOINT_URL_STS'] = 'https://sts.example.test/?x=1'

        assert_match(/AWS_ENDPOINT_URL_STS must not have a query/, source_error(TokenSources.aws).message)
      end

      def test_aws_signs_the_sts_request
        ENV['AWS_REGION'] = 'us-east-1'
        ENV['AWS_ACCESS_KEY_ID'] = 'AKIDEXAMPLE'
        ENV['AWS_SECRET_ACCESS_KEY'] = 'wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY'
        ENV['AWS_SESSION_TOKEN'] = 'session'
        server = serve { |_r| [200, {}, "<GetWebIdentityTokenResponse><WebIdentityToken>#{JWT}</WebIdentityToken></GetWebIdentityTokenResponse>"] }
        ENV['AWS_ENDPOINT_URL_STS'] = server.url

        assert_equal JWT, exchanger('https://x.test', TokenSources.aws).fetch_source_token
        request = server.requests.last

        assert_equal "Action=GetWebIdentityToken&Version=2011-06-15&Audience.member.1=#{URI.encode_www_form_component(POOL)}" \
                     '&SigningAlgorithm=RS256&DurationSeconds=300', request.body
        assert_equal 'session', request.header('x-amz-security-token')
        assert_match(%r{\AAWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/\d{8}/us-east-1/sts/aws4_request, SignedHeaders=content-type;host;x-amz-date;x-amz-security-token, Signature=\h{64}\z},
                     request.header('authorization'))
      end

      def test_aws_signature_matches_a_known_answer
        headers = AwsSource.sign('https://sts.us-east-1.amazonaws.com', 'Action=GetWebIdentityToken', %w[AKIDEXAMPLE secret], 'us-east-1', 1_700_000_000)

        assert_equal '20231114T221320Z', headers['X-Amz-Date']
        assert_equal 'AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20231114/us-east-1/sts/aws4_request, SignedHeaders=content-type;host;x-amz-date, ' \
                     "Signature=#{known_signature}", headers['Authorization']
      end

      def test_sts_xml_with_a_doctype_is_refused
        assert_raises(Error) { AwsSource.web_identity_token("<!DOCTYPE x [<!ENTITY e SYSTEM 'file:///etc/passwd'>]><WebIdentityToken>&e;</WebIdentityToken>") }
        error = assert_raises(Error) { AwsSource.web_identity_token('<Response/>') }
        assert_equal 'ElevenLabs WIF source_token_unavailable: STS response has no WebIdentityToken', error.message
        assert_equal 'a.b.c', AwsSource.web_identity_token('<r xmlns="x"><Result><WebIdentityToken>a.b.c</WebIdentityToken></Result></r>')
      end

      def test_aws_uses_imds_for_region_and_role
        server = serve do |request|
          case request.path
          when '/latest/api/token' then request.verb == 'PUT' ? [200, {}, 'imds-token'] : [405, {}, '']
          when '/latest/meta-data/placement/region' then [200, {}, 'eu-west-1']
          when '/latest/meta-data/iam/security-credentials/' then [200, {}, "role-a\n"]
          when '/latest/meta-data/iam/security-credentials/role-a' then [200, {}, { 'AccessKeyId' => 'AK', 'SecretAccessKey' => 'SK', 'Token' => 'T' }]
          else [200, {}, "<WebIdentityToken>#{JWT}</WebIdentityToken>"]
          end
        end
        ENV['AWS_EC2_METADATA_SERVICE_ENDPOINT'] = server.url
        ENV['AWS_ENDPOINT_URL_STS'] = "#{server.url}/sts"

        assert_equal JWT, exchanger('https://x.test', TokenSources.aws).fetch_source_token
        assert_equal 1, server.requests_to('/latest/api/token').length
        assert(server.requests_to('/latest/meta-data').all? { |r| r.header('x-aws-ec2-metadata-token') == 'imds-token' })
        assert_match(%r{/eu-west-1/sts/aws4_request}, server.requests_to('/sts').last.header('authorization'))
      end

      private

      # SigV4 for the inputs above, computed independently of AwsSource.sign.
      def known_signature
        canonical = "POST\n/\n\ncontent-type:application/x-www-form-urlencoded; charset=utf-8\nhost:sts.us-east-1.amazonaws.com\n" \
                    "x-amz-date:20231114T221320Z\n\ncontent-type;host;x-amz-date\n#{OpenSSL::Digest::SHA256.hexdigest('Action=GetWebIdentityToken')}"
        to_sign = "AWS4-HMAC-SHA256\n20231114T221320Z\n20231114/us-east-1/sts/aws4_request\n#{OpenSSL::Digest::SHA256.hexdigest(canonical)}"
        key = %w[20231114 us-east-1 sts aws4_request].reduce('AWS4secret') { |k, part| OpenSSL::HMAC.digest('SHA256', k, part) }
        OpenSSL::HMAC.hexdigest('SHA256', key, to_sign)
      end
    end
  end
end

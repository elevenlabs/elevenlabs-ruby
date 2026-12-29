# frozen_string_literal: true

require 'json'
require 'uri'

module Elevenlabs
  module WorkloadIdentity
    # @api private
    ExchangeResult = Struct.new(:access_token, :expires_in, :scope, :sent_at)

    # @api private
    # RFC 8693 token exchange with the spec's retries.
    class Exchanger
      GRANT_TYPE = 'urn:ietf:params:oauth:grant-type:token-exchange'
      SUBJECT_TOKEN_TYPE = 'urn:ietf:params:oauth:token-type:jwt'
      EXCHANGE_TIMEOUT = 10.0
      MAX_RETRY_AFTER = 10.0
      JITTER = 0.2
      MAX_EXCHANGE_BODY = 1 << 20
      TRANSIENT_WAITS = [0.5, 1.0].freeze
      RATE_LIMIT_WAITS = [1.0, 2.0, 4.0].freeze

      class << self
        # How long a callback source may take; tests shorten it.
        attr_accessor :callback_timeout, :sleeper
      end
      self.callback_timeout = 10.0
      self.sleeper = ->(seconds) { sleep(seconds) }

      def initialize(base_url, credentials)
        @url = "#{base_url.sub(/[?#].*\z/m, '').sub(%r{/+\z}, '')}/v1/oidc/token"
        @credentials = credentials
      end

      def exchange
        transient = 0
        rate_limited = 0
        loop do
          kind, value = attempt
          return value if kind == :ok

          if kind == :rate_limited
            raise Error.exchange_unavailable('rate limited (HTTP 429)') if rate_limited >= RATE_LIMIT_WAITS.length

            wait = value || self.class.with_jitter(RATE_LIMIT_WAITS[rate_limited])
            rate_limited += 1
          else
            raise value if transient >= TRANSIENT_WAITS.length

            wait = self.class.with_jitter(TRANSIENT_WAITS[transient])
            transient += 1
          end
          self.class.sleeper.call(wait)
        end
      end

      def fetch_source_token
        source = @credentials.token_source
        return SourceHttp.check_jws(source.describe, source.fetch) if source.is_a?(BuiltInSource)

        SourceHttp.check_jws('callback source', @credentials.callback_runner.call(self.class.callback_timeout))
      end

      def self.with_jitter(seconds)
        seconds * (1 - JITTER + (2 * JITTER * rand))
      end

      def self.retry_after(header)
        value = Float(header.to_s.strip, exception: false)
        value.nil? || !value.finite? ? nil : value.clamp(0.0, MAX_RETRY_AFTER)
      end

      def self.parse_success(body, sent_at)
        malformed = Error.exchange_unavailable('malformed 200 response')
        fields = SourceHttp.decode(body)
        raise malformed unless fields.is_a?(Hash)

        token = fields['access_token']
        expires_in = fields['expires_in']
        raise malformed unless token.is_a?(String) && !token.empty?
        raise malformed unless expires_in.is_a?(Numeric) && expires_in.positive? && expires_in.finite?
        raise malformed unless %w[issued_token_type token_type].all? { |k| fields[k].is_a?(String) && !fields[k].empty? }
        raise Error.exchange_unavailable("unsupported token_type #{fields['token_type']}") unless fields['token_type'].casecmp?('Bearer')

        scope = fields['scope']
        scope = if scope.nil?
                  ''
                else
                  (scope.is_a?(String) ? scope : JSON.generate(scope))
                end
        ExchangeResult.new(token, expires_in.to_f, scope, sent_at)
      end

      def self.rejected(body, subject_token)
        fields = SourceHttp.decode(body)
        redacted = ->(key) do
          value = fields.is_a?(Hash) ? fields[key] : nil
          value.is_a?(String) ? value.gsub(subject_token, '[redacted]') : nil
        end
        error = redacted.call('error')
        description = redacted.call('error_description')
        message = "ElevenLabs WIF token exchange rejected (#{error || 'None'}): #{description || 'None'}"
        claims = unverified_claims(subject_token)
        if claims
          claim = ->(k) {
            if claims.key?(k)
              claims[k].is_a?(String) ? claims[k] : JSON.generate(claims[k])
            else
              'None'
            end
          }
          message += " Source token: iss=#{claim.call('iss')} aud=#{claim.call('aud')} sub=#{claim.call('sub')}"
        end
        Error.new(Error::EXCHANGE_REJECTED, message, oauth_error: error, oauth_error_description: description)
      end

      def self.unverified_claims(token)
        parts = token.split('.')
        return nil if parts.length < 2

        payload = parts[1].delete('=').tr('-_', '+/').unpack1('m')
        claims = SourceHttp.decode(payload)
        claims.is_a?(Hash) ? claims : nil
      rescue ArgumentError
        nil
      end

      private

      def attempt
        begin
          subject_token = fetch_source_token
        rescue Error => e
          raise if e.permanent?

          return [:transient, e]
        end
        form = {
          'grant_type' => GRANT_TYPE, 'subject_token' => subject_token, 'subject_token_type' => SUBJECT_TOKEN_TYPE,
          'audience' => @credentials.pool, 'resource' => @credentials.resource
        }
        form['scope'] = @credentials.scope if @credentials.scope
        sent_at = Clock.now
        begin
          response = Http.request('POST', @url, headers: { 'Content-Type' => 'application/x-www-form-urlencoded', 'Accept' => 'application/json' },
                                                body: URI.encode_www_form(form), timeout: EXCHANGE_TIMEOUT, max_bytes: MAX_EXCHANGE_BODY)
        rescue HttpFailure => e
          return [:transient, Error.exchange_unavailable(e.message)]
        end
        status = response.status
        return [:ok, self.class.parse_success(response.body, sent_at)] if status == 200
        raise self.class.rejected(response.body, subject_token) if status == 400
        return [:rate_limited, self.class.retry_after(response.retry_after)] if status == 429
        return [:transient, Error.exchange_unavailable("HTTP #{status}")] if status >= 500

        raise Error.exchange_unavailable("HTTP #{status}")
      end
    end

    # @api private
    # Runs a callback source with a deadline, at most one call at a time: a call that outlives its
    # deadline keeps running, and later attempts wait on it instead of starting another.
    class CallbackRunner
      def initialize(callback)
        @callback = callback
        @lock = Mutex.new
        @worker = nil
      end

      def call(timeout)
        worker = @lock.synchronize do
          @worker = start unless @worker&.alive?
          @worker
        end
        raise Error.source_unavailable("callback source did not answer within #{format('%g', timeout)} s") unless worker.join(timeout)

        @lock.synchronize { @worker = nil if @worker.equal?(worker) }
        kind, value = worker.value
        raise value if kind == :error && value.is_a?(Error)
        raise Error.source_unavailable('callback source returned an error') if kind == :error
        raise Error.source_unavailable("callback source returned #{value.class}") unless value.is_a?(String)

        value
      end

      private

      def start
        thread = Thread.new do
          [:ok, @callback.call]
        rescue Exception => e # rubocop:disable Lint/RescueException
          [:error, e]
        end
        thread.report_on_exception = false
        thread
      end
    end

    # @api private
    # Caches one access token and refreshes it before it expires; concurrent callers share one refresh.
    class TokenManager
      MAX_REFRESH_MARGIN = 300.0
      HARD_FLOOR = 10.0

      def initialize(exchanger, log)
        @exchanger = exchanger
        @log = log
        @state = Mutex.new
        @refresh = Mutex.new
        @token = nil
        @expires_at = 0.0
        @lifetime = 0.0
        @generation = 0
        @last_failure = nil
      end

      def get
        token = fresh_token
        return token if token

        seen = @state.synchronize { @generation }
        @refresh.synchronize do
          token = fresh_token
          return token if token

          # A refresh finished while this caller waited: share its failure instead of exchanging again.
          failure = @state.synchronize { @last_failure if @generation != seen }
          return usable_token(failure) if failure

          refresh
        end
      end

      # Drops `rejected` if it is still the cached token.
      def invalidate(rejected)
        @state.synchronize { @token = nil if !rejected.nil? && rejected == @token }
      end

      private

      def fresh_token
        now = self.now
        @state.synchronize do
          margin = [MAX_REFRESH_MARGIN, @lifetime / 2].min
          @token if @token && @expires_at - now >= [margin, HARD_FLOOR].max
        end
      end

      def refresh
        begin
          result = @exchanger.exchange
        rescue Error => e
          return fallback(e)
        end
        expires_at = result.sent_at + result.expires_in
        return fallback(Error.exchange_unavailable('the issued token expired before it could be used')) if expires_at <= now

        @state.synchronize do
          @generation += 1
          @last_failure = nil
          @token = result.access_token
          @expires_at = expires_at
          @lifetime = result.expires_in
        end
        @log.debug("ElevenLabs WIF exchange succeeded: scope=#{result.scope} expires_in=#{result.expires_in.to_i}")
        result.access_token
      end

      def fallback(error)
        @state.synchronize do
          @generation += 1
          @last_failure = error
        end
        token = usable_token(error)
        @log.warn("ElevenLabs WIF token refresh failed (#{error.category}); using the current token")
        token
      end

      # The cached token if it has more than the hard floor left, else raises `error`.
      def usable_token(error)
        now = self.now
        token = @state.synchronize { @token if @token && @expires_at - now > HARD_FLOOR }
        raise error if token.nil?

        token
      end

      def now
        if !@test_clock_warned && Clock.test_clock_active?
          @test_clock_warned = true
          @log.warn("ElevenLabs WIF test clock active: token expiry follows #{Clock::TEST_CLOCK_ENV}, not real time")
        end
        Clock.now
      end
    end
  end
end

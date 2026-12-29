# frozen_string_literal: true

module Elevenlabs
  module WorkloadIdentity
    # @api private
    # Forwards to the caller's logger, if it has the method.
    class Log
      def initialize(logger)
        @logger = logger
      end

      def debug(message)
        @logger.debug(message) if @logger.respond_to?(:debug)
      end

      def warn(message)
        @logger.warn(message) if @logger.respond_to?(:warn)
      end
    end

    # @api private
    # A client's WIF binding: the base URL origin that gets the token, and its token cache.
    class Auth
      API_KEY_ENV = 'ELEVENLABS_API_KEY'

      attr_reader :base_url, :manager

      def initialize(credentials, base_url, log)
        @base_url = base_url
        @manager = TokenManager.new(Exchanger.new(base_url, credentials), log)
      end

      # The token cache for `url`, or nil when it isn't the client's origin.
      def manager_for(url)
        Urls.same_origin?(url.to_s, @base_url) ? @manager : nil
      end

      # Applies the credential precedence; returns an Auth when WIF is used, else nil.
      def self.resolve(credentials:, api_key:, base_url:, logger:)
        log = Log.new(logger)
        raise Error.config_invalid("workload_identity must be a #{Credentials.name}") if !credentials.nil? && !credentials.is_a?(Credentials)

        explicit_key = !api_key.nil? && !api_key.to_s.empty?
        if credentials
          raise Error.config_invalid('pass either an API key or workload identity credentials, not both') if explicit_key
        elsif explicit_key
          log.debug('ElevenLabs credentials: argument')
          return nil
        elsif Env.get(API_KEY_ENV)
          log.debug("ElevenLabs credentials: env #{API_KEY_ENV}")
          log.warn("#{API_KEY_ENV} is set, so #{Credentials::CONFIG_ENV} is ignored") if Env.get(Credentials::CONFIG_ENV)
          return nil
        else
          credentials = Credentials.from_env
          return nil if credentials.nil?
        end
        base = (base_url || ::Elevenlabs::Environment::DEFAULT).to_s.sub(%r{/+\z}, '')
        Urls.require_https_or_loopback(base, 'the client base URL')
        log.debug("ElevenLabs credentials: #{credentials.origin} (pool #{credentials.pool})")
        new(credentials, base, log)
      end
    end
  end
end

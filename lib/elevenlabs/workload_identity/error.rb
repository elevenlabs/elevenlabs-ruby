# frozen_string_literal: true

module Elevenlabs
  module WorkloadIdentity
    # A workload identity failure; `category` is one of CATEGORIES.
    class Error < ::Elevenlabs::Errors::ApiError
      CONFIG_INVALID = 'config_invalid'
      SOURCE_TOKEN_UNAVAILABLE = 'source_token_unavailable'
      EXCHANGE_REJECTED = 'exchange_rejected'
      EXCHANGE_UNAVAILABLE = 'exchange_unavailable'
      TOKEN_REJECTED = 'token_rejected'
      CATEGORIES = [CONFIG_INVALID, SOURCE_TOKEN_UNAVAILABLE, EXCHANGE_REJECTED, EXCHANGE_UNAVAILABLE, TOKEN_REJECTED].freeze

      attr_reader :category, :oauth_error, :oauth_error_description

      def initialize(category, message, oauth_error: nil, oauth_error_description: nil, permanent: false)
        super(message)
        @category = category
        @oauth_error = oauth_error
        @oauth_error_description = oauth_error_description
        @permanent = permanent
      end

      # The first workload identity error in `error`'s cause chain, or nil.
      def self.find(error)
        seen = {}.compare_by_identity
        while error && !seen[error]
          return error if error.is_a?(self)

          seen[error] = true
          error = error.cause
        end
        nil
      end

      # @api private
      def permanent?
        @category == CONFIG_INVALID || @permanent
      end

      class << self
        # @api private
        def config_invalid(cause) = of(CONFIG_INVALID, cause, true)
        # @api private
        def source_unavailable(cause) = of(SOURCE_TOKEN_UNAVAILABLE, cause, false)
        # @api private
        def source_misconfigured(cause) = of(SOURCE_TOKEN_UNAVAILABLE, cause, true)
        # @api private
        def exchange_unavailable(cause) = of(EXCHANGE_UNAVAILABLE, cause, false)
        # @api private
        def token_rejected(cause) = of(TOKEN_REJECTED, cause, false)

        private

        def of(category, cause, permanent)
          new(category, "ElevenLabs WIF #{category}: #{cause}", permanent: permanent)
        end
      end
    end
  end
end

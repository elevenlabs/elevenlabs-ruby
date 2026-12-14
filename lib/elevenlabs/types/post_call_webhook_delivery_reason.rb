# frozen_string_literal: true

module Elevenlabs
  module Types
    module PostCallWebhookDeliveryReason
      extend ::Elevenlabs::Internal::Types::Enum

      NOT_CONFIGURED = :not_configured
      WEBHOOK_DISABLED = :webhook_disabled
      WEBHOOK_AUTO_DISABLED = :webhook_auto_disabled
      WEBHOOK_NOT_FOUND = :webhook_not_found
      CONFIGURATION_ERROR = :configuration_error
      REDACTION_FAILED = :redaction_failed
      PERSISTENT_SESSION = :persistent_session
      NO_AUDIO = :no_audio
      INTERNAL_ERROR = :internal_error
      TIMEOUT = :timeout
      CONNECTION_ERROR = :connection_error
      HTTP_ERROR = :http_error
      RETRY_QUEUE_FULL = :retry_queue_full

      def self.load(str)
        coerce(::JSON.parse(str, symbolize_names: true))
      end

      def self.dump(value)
        coerced = coerce(value)
        ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
      end
    end
  end
end

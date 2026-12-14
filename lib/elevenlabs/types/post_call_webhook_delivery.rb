# frozen_string_literal: true

module Elevenlabs
  module Types
    class PostCallWebhookDelivery < ::Elevenlabs::Internal::Types::Model
      field :status, -> { ::Elevenlabs::Types::PostCallWebhookDeliveryStatus }, optional: false, nullable: false
      # Why the webhook was skipped or its last attempt failed.
      field :reason, -> { ::Elevenlabs::Types::PostCallWebhookDeliveryReason }, optional: false, nullable: true
      # The status code the endpoint answered with.
      field :http_status_code, -> { Integer }, optional: false, nullable: true
      # The webhook the event is sent to; unset when none is configured.
      field :webhook_id, -> { String }, optional: false, nullable: true
      # Number of the latest delivery attempt, including a retry skipped or failed before sending; 0 when the first attempt was skipped or failed before sending.
      field :attempts, -> { Integer }, optional: false, nullable: false
      # When this status was recorded.
      field :updated_at_unix_secs, -> { Integer }, optional: false, nullable: false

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

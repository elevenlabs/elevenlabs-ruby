# frozen_string_literal: true

module Elevenlabs
  module Types
    class WebhookSendResultResponseModel < ::Elevenlabs::Internal::Types::Model
      # The delivery ID, also sent in the ElevenLabs-Webhook-Delivery-Id header.
      field :delivery_id, -> { String }, optional: false, nullable: false
      field :outcome, -> { ::Elevenlabs::Types::WebhookOutcome }, optional: false, nullable: false
      # The HTTP status your endpoint returned, if it answered.
      field :response_code, -> { Integer }, optional: false, nullable: true
      # How long your endpoint took to answer, in milliseconds.
      field :latency_ms, -> { Integer }, optional: false, nullable: true
      # The Content-Type your endpoint answered with, if it answered.
      field :response_content_type, -> { String }, optional: false, nullable: true
      # The size of your endpoint's response body in bytes, if it answered. The body itself is never stored or returned.
      field :response_body_bytes, -> { Integer }, optional: false, nullable: true
      # Where a failure came from: recipient, configuration, external_transport or timeout.
      field :failure_origin, -> { String }, optional: false, nullable: true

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

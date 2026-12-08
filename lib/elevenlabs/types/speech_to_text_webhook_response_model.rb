# frozen_string_literal: true

module Elevenlabs
  module Types
    class SpeechToTextWebhookResponseModel < ::Elevenlabs::Internal::Types::Model
      # The message of the webhook response.
      field :message, -> { String }, optional: false, nullable: false
      # The request ID of the webhook response.
      field :request_id, -> { String }, optional: false, nullable: false
      # The transcription ID of the webhook response.
      field :transcription_id, -> { String }, optional: true, nullable: true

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

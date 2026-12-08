# frozen_string_literal: true

module Elevenlabs
  module Types
    class ConversationInitiationClientDataWebhook < ::Elevenlabs::Internal::Types::Model
      # The URL to send the webhook to
      field :url, -> { String }, optional: false, nullable: false
      # The headers to send with the webhook request
      field :request_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::ConversationInitiationClientDataWebhookRequestHeadersValue] }, optional: false, nullable: false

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

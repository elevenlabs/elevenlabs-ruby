# frozen_string_literal: true

module Elevenlabs
  module Types
    # The conversation's usage, in the same shape as the usage API.
    class ReceptionConversationUsage < ::Elevenlabs::Internal::Types::Model
      field :channels, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerChannelUsage] }, optional: false, nullable: false
      field :llm_tokens, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerLlmTokenUsage] }, optional: false, nullable: false
      # Where the usage stood against the plan's allowance; null when the conversation drew nothing or ended before this was recorded.
      field :state, -> { ::Elevenlabs::Types::ReceptionUsageState }, optional: false, nullable: true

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

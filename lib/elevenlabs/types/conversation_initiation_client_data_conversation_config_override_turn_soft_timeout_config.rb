# frozen_string_literal: true

module Elevenlabs
  module Types
    # Configuration for soft timeout functionality. Provides immediate feedback during longer LLM responses.
    class ConversationInitiationClientDataConversationConfigOverrideTurnSoftTimeoutConfig < ::Elevenlabs::Internal::Types::Model
      # Message to show when the first soft timeout is reached while waiting for LLM response. Supports dynamic variables (e.g., {{system__time}}, {{custom_variable}}).
      field :message, -> { String }, optional: true, nullable: false
      # Extra static filler messages for subsequent soft timeouts in the same LLM generation. The first timeout uses `message`. If fewer messages are configured than `max_soft_timeouts_per_generation`, the last configured message is repeated; otherwise a built-in filler is used.
      field :additional_soft_timeout_messages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false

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

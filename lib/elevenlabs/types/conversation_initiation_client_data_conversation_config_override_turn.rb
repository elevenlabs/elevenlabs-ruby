# frozen_string_literal: true

module Elevenlabs
  module Types
    # Configuration for turn detection
    class ConversationInitiationClientDataConversationConfigOverrideTurn < ::Elevenlabs::Internal::Types::Model
      # Configuration for soft timeout functionality. Provides immediate feedback during longer LLM responses.
      field :soft_timeout_config, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideTurnSoftTimeoutConfig }, optional: true, nullable: false
      # What the agent says when it detects a noisy environment.
      field :noisy_environment_message, -> { String }, optional: true, nullable: false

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

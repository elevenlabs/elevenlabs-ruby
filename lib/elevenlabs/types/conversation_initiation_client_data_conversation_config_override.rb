# frozen_string_literal: true

module Elevenlabs
  module Types
    class ConversationInitiationClientDataConversationConfigOverride < ::Elevenlabs::Internal::Types::Model
      # Configuration for conversational transcription
      field :asr, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideAsr }, optional: true, nullable: false
      # Configuration for turn detection
      field :turn, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideTurn }, optional: true, nullable: false
      # Configuration for conversational text to speech
      field :tts, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideTts }, optional: true, nullable: false
      # Configuration for conversational events
      field :conversation, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideConversation }, optional: true, nullable: false
      # Agent specific configuration
      field :agent, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideAgent }, optional: true, nullable: false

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

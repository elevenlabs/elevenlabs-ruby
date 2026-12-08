# frozen_string_literal: true

module Elevenlabs
  module Types
    class ConversationalConfigAPIModelWorkflowOverrideInput < ::Elevenlabs::Internal::Types::Model
      # Configuration for conversational transcription
      field :asr, -> { ::Elevenlabs::Types::AsrConversationalConfigWorkflowOverride }, optional: true, nullable: true
      # Configuration for turn detection
      field :turn, -> { ::Elevenlabs::Types::TurnConfigWorkflowOverride }, optional: true, nullable: true
      # Configuration for conversational text to speech
      field :tts, -> { ::Elevenlabs::Types::TtsConversationalConfigWorkflowOverrideInput }, optional: true, nullable: true
      # Configuration for conversational events
      field :conversation, -> { ::Elevenlabs::Types::ConversationConfigWorkflowOverrideInput }, optional: true, nullable: true
      # Language presets for conversations
      field :language_presets, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::LanguagePresetInput] }, optional: true, nullable: true
      # Configuration for voice activity detection
      field :vad, -> { ::Elevenlabs::Types::VadConfigWorkflowOverride }, optional: true, nullable: true
      # Agent specific configuration
      field :agent, -> { ::Elevenlabs::Types::AgentConfigAPIModelWorkflowOverrideInput }, optional: true, nullable: true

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

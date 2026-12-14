# frozen_string_literal: true

module Elevenlabs
  module Types
    # Configuration for conversational text to speech
    class ConversationInitiationClientDataConversationConfigOverrideTts < ::Elevenlabs::Internal::Types::Model
      # The model to use for TTS
      field :model_id, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideTtsModelId }, optional: true, nullable: false
      # The voice ID to use for TTS
      field :voice_id, -> { String }, optional: true, nullable: false
      # Additional supported voices for the agent
      field :supported_voices, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideTtsSupportedVoicesItem] }, optional: true, nullable: false
      # The stability of generated speech
      field :stability, -> { Float }, optional: true, nullable: false
      # The speed of generated speech
      field :speed, -> { Float }, optional: true, nullable: false
      # The similarity boost for generated speech
      field :similarity_boost, -> { Float }, optional: true, nullable: false
      # The clone strength for generated speech
      field :clone_strength, -> { Float }, optional: true, nullable: false
      # The gain in dB for generated speech
      field :gain_db, -> { Float }, optional: true, nullable: false
      # The pronunciation dictionary locators
      field :pronunciation_dictionary_locators, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideTtsPronunciationDictionaryLocatorsItem] }, optional: true, nullable: false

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

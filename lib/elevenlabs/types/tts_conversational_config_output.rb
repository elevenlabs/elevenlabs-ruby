# frozen_string_literal: true

module Elevenlabs
  module Types
    class TtsConversationalConfigOutput < ::Elevenlabs::Internal::Types::Model
      field :model_id, -> { ::Elevenlabs::Types::TtsConversationalModel }, optional: true, nullable: false
      # The voice ID to use for TTS
      field :voice_id, -> { String }, optional: true, nullable: false
      # Additional supported voices for the agent
      field :supported_voices, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SupportedVoice] }, optional: true, nullable: false
      # When enabled, applies expressive audio tags prompt. Automatically disabled for non-v3 models.
      field :expressive_mode, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Suggested audio tags to boost expressive speech (for eleven_v3 and eleven_v3_conversational models). The agent can still use other tags not listed here.
      field :suggested_audio_tags, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SuggestedAudioTag] }, optional: true, nullable: false
      field :agent_output_audio_format, -> { ::Elevenlabs::Types::TtsOutputFormat }, optional: true, nullable: false
      field :optimize_streaming_latency, -> { ::Elevenlabs::Types::TtsOptimizeStreamingLatency }, optional: true, nullable: false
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
      # Method for converting numbers to words before sending to TTS
      field :text_normalisation_type, -> { ::Elevenlabs::Types::TextNormalisationType }, optional: true, nullable: false
      # The pronunciation dictionary locators
      field :pronunciation_dictionary_locators, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::PydanticPronunciationDictionaryVersionLocator] }, optional: true, nullable: false
      # Opt-in to SSML phoneme tag handling for V3 models. When enabled, phoneme tags (inline and from pronunciation dictionaries) are parsed into inline IPA before being sent to the model.
      field :enable_phoneme_tags, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Optional TTS effects spec: filter preset, distance (proximity EQ), and environment (convolution reverb).
      field :audio_effects, -> { ::Elevenlabs::Types::EffectsSpecOutput }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(suggested_audio_tags, 'suggested_audio_tags', max_items: 20)
        Validator.validate_number!(stability, 'stability', min: 0, max: 1)
        Validator.validate_number!(speed, 'speed', min: 0.7, max: 1.2)
        Validator.validate_number!(similarity_boost, 'similarity_boost', min: 0, max: 1)
        Validator.validate_number!(clone_strength, 'clone_strength', min: 0, max: 1)
        Validator.validate_number!(gain_db, 'gain_db', min: -12, max: 12)
      end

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

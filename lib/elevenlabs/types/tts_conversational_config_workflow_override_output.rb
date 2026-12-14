# frozen_string_literal: true

module Elevenlabs
  module Types
    class TtsConversationalConfigWorkflowOverrideOutput < ::Elevenlabs::Internal::Types::Model
      # The model to use for TTS
      field :model_id, -> { ::Elevenlabs::Types::TtsConversationalModel }, optional: true, nullable: false
      # The voice ID to use for TTS
      field :voice_id, -> { String }, optional: true, nullable: true
      # Additional supported voices for the agent
      field :supported_voices, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SupportedVoice] }, optional: true, nullable: true
      # When enabled, applies expressive audio tags prompt. Automatically disabled for non-v3 models.
      field :expressive_mode, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Suggested audio tags to boost expressive speech (for eleven_v3 and eleven_v3_conversational models). The agent can still use other tags not listed here.
      field :suggested_audio_tags, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SuggestedAudioTag] }, optional: true, nullable: true
      # The audio format to use for TTS
      field :agent_output_audio_format, -> { ::Elevenlabs::Types::TtsOutputFormat }, optional: true, nullable: false
      # Deprecated: this field is a no-op and is ignored.
      field :optimize_streaming_latency, -> { ::Elevenlabs::Types::TtsOptimizeStreamingLatency }, optional: true, nullable: false
      # The stability of generated speech
      field :stability, -> { Float }, optional: true, nullable: true
      # The speed of generated speech
      field :speed, -> { Float }, optional: true, nullable: true
      # The similarity boost for generated speech
      field :similarity_boost, -> { Float }, optional: true, nullable: true
      # The clone strength for generated speech
      field :clone_strength, -> { Float }, optional: true, nullable: true
      # The gain in dB for generated speech
      field :gain_db, -> { Float }, optional: true, nullable: true
      # Method for converting numbers to words before converting text to speech. If set to SYSTEM_PROMPT, the system prompt will be updated to include normalization instructions. If set to ELEVENLABS, the text will be normalized after generation, incurring slight additional latency.
      field :text_normalisation_type, -> { ::Elevenlabs::Types::TextNormalisationType }, optional: true, nullable: false
      # The pronunciation dictionary locators
      field :pronunciation_dictionary_locators, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::PydanticPronunciationDictionaryVersionLocator] }, optional: true, nullable: true
      # Opt-in to SSML phoneme tag handling for V3 models. When enabled, phoneme tags (inline and from pronunciation dictionaries) are parsed into inline IPA before being sent to the model.
      field :enable_phoneme_tags, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Optional TTS effects spec: filter preset, distance (proximity EQ), and environment (convolution reverb).
      field :audio_effects, -> { ::Elevenlabs::Types::EffectsSpecOutput }, optional: true, nullable: true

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

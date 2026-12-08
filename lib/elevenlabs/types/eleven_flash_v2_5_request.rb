# frozen_string_literal: true

module Elevenlabs
  module Types
    # Request body for the ElevenLabs Flash v2.5 TTS model.
    class ElevenFlashV25Request < ::Elevenlabs::Internal::Types::Model
      # Include to send the generation's result to the workspace's configured flows webhooks once it completes or fails. The webhook payload matches the terminal response of the corresponding GET endpoint.
      field :webhook, -> { ::Elevenlabs::Types::WebhookTarget }, optional: true, nullable: false
      # The text to synthesize into speech.
      field :text, -> { String }, optional: false, nullable: false
      # The ID of the voice to speak with.
      field :voice, -> { String }, optional: false, nullable: false
      # The audio encoding of the output, as `codec_sampleRateHz_bitrateKbps`. `mp3_44100_192` requires the Creator tier or above.
      field :output_format, -> { ::Elevenlabs::Types::ElevenFlashV25RequestOutputFormat }, optional: true, nullable: false
      # Pronunciation dictionaries to apply to the text, in order of precedence. Up to 3.
      field :pronunciation_dictionary_locators, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ElevenFlashV25RequestPronunciationDictionaryLocatorsItem] }, optional: true, nullable: false
      # The model to use for the generation.
      field :model_id, -> { ::Elevenlabs::Types::ElevenFlashV25RequestModelID }, optional: false, nullable: false
      # ISO 639-1 language code to enforce on the output. Omit to detect the language from the text.
      field :language_code, -> { String }, optional: true, nullable: true
      # Overrides for the voice's saved settings, applied to this generation only.
      field :voice_settings, -> { ::Elevenlabs::Types::ElevenFlashV25VoiceSettings }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_array!(pronunciation_dictionary_locators, 'pronunciation_dictionary_locators', max_items: 3)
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

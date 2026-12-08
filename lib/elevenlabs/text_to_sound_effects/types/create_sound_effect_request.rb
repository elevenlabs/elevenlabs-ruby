# frozen_string_literal: true

module Elevenlabs
  module TextToSoundEffects
    module Types
      class CreateSoundEffectRequest < ::Elevenlabs::Internal::Types::Model
        # Output format of the generated audio. Formatted as codec_sample_rate_bitrate. So an mp3 with 22.05kHz sample rate at 32kbs is represented as mp3_22050_32. MP3 with 192kbps bitrate requires you to be subscribed to Creator tier or above. PCM and WAV formats with 44.1kHz sample rate requires you to be subscribed to Pro tier or above. Note that the μ-law format (sometimes written mu-law, often approximated as u-law) is commonly used for Twilio audio inputs.
        field :output_format, -> { ::Elevenlabs::TextToSoundEffects::Types::ConvertTextToSoundEffectsRequestOutputFormat }, optional: true, nullable: true
        # When enable_logging is set to false zero retention mode will be used for the request. Zero retention mode may only be used by enterprise customers.
        field :enable_logging, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # The text that will get converted into a sound effect.
        field :text, -> { String }, optional: false, nullable: false
        # Whether to create a sound effect that loops smoothly.
        field :loop, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # The duration of the sound which will be generated in seconds. Must be at least 0.5 and at most 30. If set to None we will guess the optimal duration using the prompt. Defaults to None.
        field :duration_seconds, -> { Float }, optional: true, nullable: true
        # A higher prompt influence makes your generation follow the prompt more closely while also making generations less variable. Must be a value between 0 and 1. Defaults to 0.3.
        field :prompt_influence, -> { Float }, optional: true, nullable: true
        field :model_id, -> { ::Elevenlabs::Types::SfxModelID }, optional: true, nullable: false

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
end

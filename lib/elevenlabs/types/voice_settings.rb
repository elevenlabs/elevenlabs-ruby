# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoiceSettings < ::Elevenlabs::Internal::Types::Model
      # Determines how stable the voice is and the randomness between each generation. Lower values introduce broader emotional range for the voice. Higher values can result in a monotonous voice with limited emotion.
      field :stability, -> { Float }, optional: true, nullable: true
      # This setting boosts the similarity to the original speaker. Using this setting requires a slightly higher computational load, which in turn increases latency.
      field :use_speaker_boost, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Determines how closely the AI should adhere to the original voice when attempting to replicate it.
      field :similarity_boost, -> { Float }, optional: true, nullable: true
      # Determines the style exaggeration of the voice. This setting attempts to amplify the style of the original speaker. It does consume additional computational resources and might increase latency if set to anything other than 0.
      field :style, -> { Float }, optional: true, nullable: true
      # Adjusts the speed of the voice. A value of 1.0 is the default speed, while values less than 1.0 slow down the speech, and values greater than 1.0 speed it up.
      field :speed, -> { Float }, optional: true, nullable: true
      # Controls how closely the output matches your professional voice clone samples (0–1). Lower values sound more versatile, while higher values preserve more of the original voice characteristics. We recommend 0 for most use cases, but if you do run into issues 0.5 could be a good fallback. Applies only to professional voice clones fine-tuned for the selected v4 model.
      field :clone_strength, -> { Float }, optional: true, nullable: true

      def validate!
        Validator.validate_number!(stability, 'stability', min: 0, max: 1)
        Validator.validate_number!(similarity_boost, 'similarity_boost', min: 0, max: 1)
        Validator.validate_number!(clone_strength, 'clone_strength', min: 0, max: 1)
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

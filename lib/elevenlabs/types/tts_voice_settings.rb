# frozen_string_literal: true

module Elevenlabs
  module Types
    # Overrides for the voice's saved settings, applied to one generation.
    class TtsVoiceSettings < ::Elevenlabs::Internal::Types::Model
      # How consistent the voice stays across generations. Lower values give more expressive, varied speech.
      field :stability, -> { Float }, optional: true, nullable: true
      # How closely the output adheres to the original voice.
      field :similarity_boost, -> { Float }, optional: true, nullable: true
      # How strongly the speaking style is exaggerated.
      field :style, -> { Float }, optional: true, nullable: true
      # Whether to boost similarity to the original speaker, at some latency cost.
      field :use_speaker_boost, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # The speed of the generated speech, where 1.0 is the voice's natural pace.
      field :speed, -> { Float }, optional: true, nullable: true

      def validate!
        Validator.validate_number!(stability, 'stability', min: 0, max: 1)
        Validator.validate_number!(similarity_boost, 'similarity_boost', min: 0, max: 1)
        Validator.validate_number!(style, 'style', min: 0, max: 1)
        Validator.validate_number!(speed, 'speed', min: 0.7, max: 1.2)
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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # Overrides for the voice's saved settings, applied to one generation.
    class ElevenV3VoiceSettings < ::Elevenlabs::Internal::Types::Model
      # How consistent the voice stays across generations. Lower values give more expressive, varied speech.
      field :stability, -> { Float }, optional: true, nullable: true

      def validate!
        Validator.validate_number!(stability, 'stability', min: 0, max: 1)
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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class LargeResultHandling < ::Elevenlabs::Internal::Types::Model
      field :enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Results longer than this many characters reach the agent in text conversations as a preview it can read from; if not set, the default for the model is used.
      field :max_text_result_length, -> { Integer }, optional: true, nullable: true
      # Results longer than this many characters reach the agent in voice conversations as a preview it can read from; if not set, the default for the model is used.
      field :max_voice_result_length, -> { Integer }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_integer!(max_text_result_length, 'max_text_result_length', max: 262_144)
        ::Elevenlabs::Validator.validate_integer!(max_voice_result_length, 'max_voice_result_length', max: 262_144)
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

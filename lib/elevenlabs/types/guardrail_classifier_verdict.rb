# frozen_string_literal: true

module Elevenlabs
  module Types
    class GuardrailClassifierVerdict < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::GuardrailClassifierVerdictType }, optional: true, nullable: false
      # Classifier score for the triggered category, from 0 to 1.
      field :score, -> { Float }, optional: false, nullable: false
      # Score at or above which the guardrail triggers.
      field :threshold, -> { Float }, optional: false, nullable: false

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

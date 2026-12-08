# frozen_string_literal: true

module Elevenlabs
  module Types
    class UnitTestGuardrailTriggerEvaluationModel < ::Elevenlabs::Internal::Types::Model
      # Match any guardrail triggered by the generated turn.
      field :type, -> { ::Elevenlabs::Types::UnitTestGuardrailTriggerEvaluationModelType }, optional: true, nullable: false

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

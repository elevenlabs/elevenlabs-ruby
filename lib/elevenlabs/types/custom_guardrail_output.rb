# frozen_string_literal: true

module Elevenlabs
  module Types
    # Container for custom guardrails, matching ModerationGuardrail pattern
    class CustomGuardrailOutput < ::Elevenlabs::Internal::Types::Model
      # Config container for custom guardrails list
      field :config, -> { ::Elevenlabs::Types::CustomGuardrailsConfigOutput }, optional: true, nullable: false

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

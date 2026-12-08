# frozen_string_literal: true

module Elevenlabs
  module Types
    # Config container for custom guardrails list
    class CustomGuardrailsConfigOutput < ::Elevenlabs::Internal::Types::Model
      field :configs, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::CustomGuardrailConfig] }, optional: true, nullable: false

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

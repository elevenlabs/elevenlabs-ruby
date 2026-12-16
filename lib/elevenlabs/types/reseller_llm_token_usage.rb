# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerLlmTokenUsage < ::Elevenlabs::Internal::Types::Model
      field :charge_type, -> { ::Elevenlabs::Types::LlmChargeType }, optional: false, nullable: false
      # The LLM, as on your usage invoice; null for resellers not billed per model.
      field :model, -> { ::Elevenlabs::Types::Llm }, optional: false, nullable: false
      # Tokens.
      field :quantity, -> { Float }, optional: false, nullable: false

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

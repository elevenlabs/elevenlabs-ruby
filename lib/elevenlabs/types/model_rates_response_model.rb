# frozen_string_literal: true

module Elevenlabs
  module Types
    class ModelRatesResponseModel < ::Elevenlabs::Internal::Types::Model
      # The cost multiplier for characters.
      field :character_cost_multiplier, -> { Float }, optional: false, nullable: false
      # Discount multiplier applied to cost estimates. Defaults to 1.0 (no discount).
      field :cost_discount_multiplier, -> { Float }, optional: true, nullable: false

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

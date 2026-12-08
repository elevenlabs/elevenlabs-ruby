# frozen_string_literal: true

module Elevenlabs
  module Types
    # A tier you can sell.
    class ResellerTierResponse < ::Elevenlabs::Internal::Types::Model
      field :tier_id, -> { String }, optional: false, nullable: false
      field :display_name, -> { String }, optional: false, nullable: false
      # What the prices are in. The same for every tier on a ladder.
      field :currency, -> { ::Elevenlabs::Types::ResellerTierResponseCurrency }, optional: false, nullable: false
      # A tier's prices and the limits shown on its tier card.
      field :tier_economics, -> { ::Elevenlabs::Types::ResellerTierEconomics }, optional: false, nullable: false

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

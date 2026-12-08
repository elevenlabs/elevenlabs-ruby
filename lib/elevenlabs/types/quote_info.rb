# frozen_string_literal: true

module Elevenlabs
  module Types
    class QuoteInfo < ::Elevenlabs::Internal::Types::Model
      # The quoted price for this item in USD. Use the order's total_amount_usd for the combined order total.
      field :amount_usd, -> { Float }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class ListOrdersResponse < ::Elevenlabs::Internal::Types::Model
      # The list of orders matching the query.
      field :orders, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::OrderSummary] }, optional: false, nullable: false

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

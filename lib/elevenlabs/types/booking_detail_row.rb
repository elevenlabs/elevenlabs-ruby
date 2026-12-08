# frozen_string_literal: true

module Elevenlabs
  module Types
    # A row in the booking details table (label + value, both block lists).
    class BookingDetailRow < ::Elevenlabs::Internal::Types::Model
      field :label, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::BookingDetailRowLabelItem] }, optional: true, nullable: false
      field :value, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::BookingDetailRowValueItem] }, optional: true, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class OrderDeliverablesResponse < ::Elevenlabs::Internal::Types::Model
      # The list of delivered files for the order. Empty if the order is not yet completed.
      field :deliverables, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DeliverableInfo] }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class RemoveOrderItemResponse < ::Elevenlabs::Internal::Types::Model
      # Whether the item was successfully removed.
      field :success, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

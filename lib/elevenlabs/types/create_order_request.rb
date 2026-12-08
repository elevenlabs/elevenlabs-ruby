# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateOrderRequest < ::Elevenlabs::Internal::Types::Model
      # When true, creates a sandbox order that auto-progresses without producer intervention.
      field :sandbox, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

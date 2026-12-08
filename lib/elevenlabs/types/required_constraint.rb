# frozen_string_literal: true

module Elevenlabs
  module Types
    # A set of fields that must all be present to satisfy this constraint.
    class RequiredConstraint < ::Elevenlabs::Internal::Types::Model
      field :required, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false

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

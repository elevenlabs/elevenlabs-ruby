# frozen_string_literal: true

module Elevenlabs
  module Types
    # A model that represents an tool dependent on a knowledge base/tools
    # to which the user has no direct access.
    class DependentUnknownToolIdentifier < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::DependentUnknownToolIdentifierType }, optional: true, nullable: false
      field :id, -> { String }, optional: false, nullable: false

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

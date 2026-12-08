# frozen_string_literal: true

module Elevenlabs
  module Types
    class AstNumberNodeInput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::AstNumberNodeInputType }, optional: true, nullable: false
      # Value of this literal.
      field :value, -> { ::Elevenlabs::Types::AstNumberNodeInputValue }, optional: false, nullable: false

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

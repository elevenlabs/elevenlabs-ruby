# frozen_string_literal: true

module Elevenlabs
  module Types
    module EagerEndOfTurnMessageType
      extend ::Elevenlabs::Internal::Types::Enum

      EAGER_END_OF_TURN = :eager_end_of_turn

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

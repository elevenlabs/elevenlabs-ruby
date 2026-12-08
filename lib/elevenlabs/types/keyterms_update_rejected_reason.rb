# frozen_string_literal: true

module Elevenlabs
  module Types
    module KeytermsUpdateRejectedReason
      extend ::Elevenlabs::Internal::Types::Enum

      TOO_MANY_TERMS = :too_many_terms
      TOO_MANY_CHARACTERS = :too_many_characters
      INVALID_KEYTERM = :invalid_keyterm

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

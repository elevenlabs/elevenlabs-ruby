# frozen_string_literal: true

module Elevenlabs
  module Types
    module InitAckAuthScheme
      extend ::Elevenlabs::Internal::Types::Enum

      ML_DSA_44 = :'ml-dsa-44'
      HS256 = :hs256
      NONE = :none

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class SingleUseTokenResponseModel < ::Elevenlabs::Internal::Types::Model
      # A time bound single use token that expires after 15 minutes. Will be consumed on use.
      field :token, -> { String }, optional: false, nullable: false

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

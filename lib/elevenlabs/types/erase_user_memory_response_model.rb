# frozen_string_literal: true

module Elevenlabs
  module Types
    class EraseUserMemoryResponseModel < ::Elevenlabs::Internal::Types::Model
      field :erased_at_unix_secs, -> { Integer }, optional: false, nullable: false
      field :opted_out, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

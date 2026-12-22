# frozen_string_literal: true

module Elevenlabs
  module Types
    module DataCollectionJsonSchemaPropertyType
      extend ::Elevenlabs::Internal::Types::Union

      member -> { ::Elevenlabs::Types::Type11 }
      member -> { ::Elevenlabs::Internal::Types::Array[String] }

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

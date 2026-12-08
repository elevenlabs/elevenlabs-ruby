# frozen_string_literal: true

module Elevenlabs
  module Types
    class LlmLiteralJSONSchemaProperty < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::LlmLiteralJSONSchemaPropertyType }, optional: false, nullable: false
      field :description, -> { String }, optional: false, nullable: false
      # List of allowed string values for string type parameters
      field :enum, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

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

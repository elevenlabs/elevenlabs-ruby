# frozen_string_literal: true

module Elevenlabs
  module Types
    # A query param holding several literals, sent as a repeated key (?a=x&a=y).
    class QueryArrayJSONSchemaPropertyInput < ::Elevenlabs::Internal::Types::Model
      field :property_kind, -> { ::Elevenlabs::Types::QueryArrayJSONSchemaPropertyInputPropertyKind }, optional: true, nullable: false
      field :description, -> { String }, optional: true, nullable: false
      # When set, the entire parameter is populated from this dynamic variable at runtime. Mutually exclusive with description (LLM-provided value), constant_value, and is_omitted.
      field :dynamic_variable, -> { String }, optional: true, nullable: false
      # When set, the entire array uses this constant value at runtime. Mutually exclusive with description (LLM-provided array), dynamic_variable, and is_omitted.
      field :constant_value, -> { ::Elevenlabs::Internal::Types::Array[Object] }, optional: true, nullable: true
      # If true, this parameter will be completely omitted from the request. Only valid for optional parameters. Mutually exclusive with description, dynamic_variable, and constant_value.
      field :is_omitted, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :type, -> { ::Elevenlabs::Types::QueryArrayJSONSchemaPropertyInputType }, optional: false, nullable: false
      # Schema for each value; must be a string, number or boolean.
      field :items, -> { ::Elevenlabs::Types::QueryArrayJSONSchemaPropertyInputItems }, optional: true, nullable: false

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

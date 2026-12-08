# frozen_string_literal: true

module Elevenlabs
  module Types
    class ObjectJSONSchemaPropertyInput < ::Elevenlabs::Internal::Types::Model
      field :property_kind, -> { ::Elevenlabs::Types::ObjectJSONSchemaPropertyInputPropertyKind }, optional: true, nullable: false
      field :description, -> { String }, optional: true, nullable: false
      # When set, the entire parameter is populated from this dynamic variable at runtime. Mutually exclusive with description (LLM-provided value), constant_value, and is_omitted.
      field :dynamic_variable, -> { String }, optional: true, nullable: false
      # When set, the entire object uses this constant JSON value at runtime. Mutually exclusive with description (LLM-provided object), dynamic_variable, and is_omitted.
      field :constant_value, -> { Object }, optional: true, nullable: true
      # If true, this parameter will be completely omitted from the request. Only valid for optional parameters. Mutually exclusive with description, dynamic_variable, and constant_value.
      field :is_omitted, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :type, -> { ::Elevenlabs::Types::ObjectJSONSchemaPropertyInputType }, optional: true, nullable: false
      field :required, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      field :properties, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::ObjectJSONSchemaPropertyInputPropertiesValue] }, optional: true, nullable: false
      field :required_constraints, -> { ::Elevenlabs::Types::RequiredConstraints }, optional: true, nullable: true
      # Makes the object a map: the LLM may add keys beyond `properties`, and each of their values follows this schema, which the LLM must fill. Only for an LLM-provided nested object; ignored on a tool's top-level schema.
      field :additional_properties, -> { ::Elevenlabs::Types::ObjectJSONSchemaPropertyInputAdditionalProperties }, optional: true, nullable: true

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

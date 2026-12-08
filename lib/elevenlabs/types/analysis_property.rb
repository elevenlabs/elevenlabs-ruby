# frozen_string_literal: true

module Elevenlabs
  module Types
    # Data collection property with optional per-item LLM override for post-call analysis.
    #
    # `TODO`: migrate to composition (value_schema: LiteralJsonSchemaProperty + llm) instead of
    # inheritance, so this generalizes cleanly to object/array schemas in the future.
    class AnalysisProperty < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::AnalysisPropertyType }, optional: false, nullable: false
      # The description of the property. When set, the LLM will provide the value based on this description. Mutually exclusive with dynamic_variable, is_system_provided, constant_value, and is_omitted.
      field :description, -> { String }, optional: true, nullable: false
      # List of allowed string values for string type parameters
      field :enum, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # If true, the value will be populated by the system at runtime. Used by API Integration Webhook tools for templating. Mutually exclusive with description, dynamic_variable, constant_value, and is_omitted.
      field :is_system_provided, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The name of the dynamic variable to use for this property's value. Mutually exclusive with description, is_system_provided, constant_value, and is_omitted.
      field :dynamic_variable, -> { String }, optional: true, nullable: false
      # Server-side rejection guard for an LLM-provided value: the runtime rejects any value outside the permitted set this object names, and the set is not advertised to the LLM as an enum. Only supported when the value source is `description`; combining it with dynamic_variable, is_system_provided, constant_value, or is_omitted is rejected.
      field :allowed_values, -> { ::Elevenlabs::Types::AllowedValues }, optional: true, nullable: false
      # DEPRECATED: use `allowed_values` instead. When set, the LLM provides the value but the runtime rejects any value not present in the list held by this dynamic variable (must be a JSON array such as ["ws_alpha", "ws_beta"]). Use to let the LLM pick from a server-verified set (e.g. the IDs the current user is allowed to access). Requires description; mutually exclusive with dynamic_variable, is_system_provided, constant_value, and is_omitted.
      field :allowed_values_dynamic_variable, -> { String }, optional: true, nullable: false
      # A constant value to use for this property. Mutually exclusive with description, dynamic_variable, is_system_provided, and is_omitted.
      field :constant_value, -> { ::Elevenlabs::Types::AnalysisPropertyConstantValue }, optional: true, nullable: true
      # If true, this parameter will be completely omitted from the request. Only valid for optional parameters. Mutually exclusive with description, dynamic_variable, is_system_provided, and constant_value.
      field :is_omitted, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The name of this data collection item.
      field :name, -> { String }, optional: true, nullable: true
      # LLM model to use for this analysis item. If not set, uses agent's analysis_llm default.
      field :llm, -> { ::Elevenlabs::Types::Llm }, optional: true, nullable: false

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

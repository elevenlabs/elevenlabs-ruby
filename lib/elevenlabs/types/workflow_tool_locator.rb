# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowToolLocator < ::Elevenlabs::Internal::Types::Model
      field :tool_id, -> { String }, optional: false, nullable: false
      # Per-node parameter overrides applied on top of the tool's own configuration. Keys are dotted parameter paths (webhook tools prefix keys with path_params./query_params./request_body.). These take precedence over any overrides already defined on the tool itself.
      field :schema_overrides, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::WorkflowToolLocatorSchemaOverridesValue] }, optional: true, nullable: true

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

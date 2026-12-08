# frozen_string_literal: true

module Elevenlabs
  module Types
    # Snapshot of the MCP tool definition that was approved.
    class McpApprovedToolDefinition < ::Elevenlabs::Internal::Types::Model
      # The MCP server-provided tool description at approval time
      field :description, -> { String }, optional: true, nullable: false
      # The MCP server-provided JSON input schema at approval time
      field :input_schema, -> { Object }, optional: true, nullable: false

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

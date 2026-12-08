# frozen_string_literal: true

module Elevenlabs
  module Types
    class McpToolCallClientEvent < ::Elevenlabs::Internal::Types::Model
      field :mcp_tool_call, -> { ::Elevenlabs::Types::McpToolCallClientEventMcpToolCall }, optional: false, nullable: false
      field :type, -> { ::Elevenlabs::Types::McpToolCallClientEventType }, optional: true, nullable: false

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

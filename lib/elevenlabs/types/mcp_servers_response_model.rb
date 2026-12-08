# frozen_string_literal: true

module Elevenlabs
  module Types
    # Response model for a list of MCP Server configurations.
    class McpServersResponseModel < ::Elevenlabs::Internal::Types::Model
      field :mcp_servers, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::McpServerResponseModel] }, optional: false, nullable: false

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

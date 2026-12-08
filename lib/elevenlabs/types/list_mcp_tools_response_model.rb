# frozen_string_literal: true

module Elevenlabs
  module Types
    # Response model for testing tools available on an MCP server.
    class ListMcpToolsResponseModel < ::Elevenlabs::Internal::Types::Model
      # Indicates if the operation was successful.
      field :success, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # A list of tools available on the MCP server.
      field :tools, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::Tool] }, optional: false, nullable: false
      # Derived approval states for currently discovered tools. Populated only for persisted MCP servers using per-tool approval; otherwise empty.
      field :tool_approval_statuses, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::McpToolApprovalStatus] }, optional: true, nullable: false
      # Error message if the operation was not successful.
      field :error_message, -> { String }, optional: true, nullable: true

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

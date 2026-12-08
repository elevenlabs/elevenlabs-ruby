# frozen_string_literal: true

module Elevenlabs
  module Agents
    module McpServers
      module ToolApprovals
        module Types
          # Request model for adding approval for a single MCP tool.
          class McpToolAddApprovalRequestModel < ::Elevenlabs::Internal::Types::Model
            # ID of the MCP Server.
            field :mcp_server_id, -> { String }, optional: false, nullable: false
            # The name of the MCP tool
            field :tool_name, -> { String }, optional: false, nullable: false
            # The description of the MCP tool
            field :tool_description, -> { String }, optional: false, nullable: false
            # The input schema of the MCP tool (the schema defined on the MCP server before ElevenLabs does any extra processing)
            field :input_schema, -> { Object }, optional: true, nullable: false
            # Defines the tool-level approval policy.
            field :approval_policy, -> { ::Elevenlabs::Types::McpToolApprovalPolicy }, optional: true, nullable: false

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
    end
  end
end

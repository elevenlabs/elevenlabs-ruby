# frozen_string_literal: true

module Elevenlabs
  module Agents
    module McpServers
      module ToolApprovals
        module Types
          class DeleteToolApprovalsRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the MCP Server.
            field :mcp_server_id, -> { String }, optional: false, nullable: false

            # Name of the MCP tool to remove approval for.
            field :tool_name, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

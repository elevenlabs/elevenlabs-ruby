# frozen_string_literal: true

module Elevenlabs
  module Agents
    module McpServers
      module Types
        class DeleteMcpServersRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the MCP Server.
          field :mcp_server_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

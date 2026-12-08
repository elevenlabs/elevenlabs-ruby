# frozen_string_literal: true

module Elevenlabs
  module Agents
    module McpServers
      module Tools
        module Types
          class ListToolsRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the MCP Server.
            field :mcp_server_id, -> { String }, optional: false, nullable: false

            # Environment whose values are used when the MCP server URL, headers, or auth connection reference environment variables. Mirrors the environment a conversation would run in; defaults to production.
            field :environment, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

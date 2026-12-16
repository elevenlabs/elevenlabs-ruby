# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Tools
      module Types
        class GetDependentAgentsToolsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the requested tool.
          field :tool_id, -> { String }, optional: false, nullable: false

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true

          # How many documents to return at maximum. Can not exceed 100, defaults to 30.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Whether to also return the branches that reference this tool. Set this to false for a faster response if you only need the agents.
          field :include_branches, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        end
      end
    end
  end
end

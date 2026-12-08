# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Types
      class ListAgentsRequest < ::Elevenlabs::Internal::Types::Model
        # How many Agents to return at maximum. Can not exceed 100, defaults to 30.
        field :page_size, -> { Integer }, optional: true, nullable: true

        # Search by agents name.
        field :search, -> { String }, optional: true, nullable: true

        # Filter agents by archived status
        field :archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # If set to true, the endpoint will omit any agents that were shared with you by someone else and include only the ones you own. Deprecated: use created_by_user_id instead.
        field :show_only_owned_agents, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # Filter agents by creator user ID. When set, only agents created by this user are returned. Takes precedence over show_only_owned_agents. Use '@me' to refer to the authenticated user.
        field :created_by_user_id, -> { String }, optional: true, nullable: true

        # Filter agents by tag. Repeat the parameter to match any of several tags.
        field :tags, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

        # The direction to sort the results
        field :sort_direction, -> { ::Elevenlabs::Types::SortDirection }, optional: true, nullable: true

        # The field to sort the results by
        field :sort_by, -> { ::Elevenlabs::Types::AgentSortBy }, optional: true, nullable: true

        # Used for fetching next page. Cursor is returned in the response.
        field :cursor, -> { String }, optional: true, nullable: true
      end
    end
  end
end

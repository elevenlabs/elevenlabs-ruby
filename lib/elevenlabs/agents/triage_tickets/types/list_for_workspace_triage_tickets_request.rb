# frozen_string_literal: true

module Elevenlabs
  module Agents
    module TriageTickets
      module Types
        class ListForWorkspaceTriageTicketsRequest < ::Elevenlabs::Internal::Types::Model
          # How many agent issues to return. Can not exceed 100.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Only issues for this agent.
          field :agent_id, -> { String }, optional: true, nullable: true

          # Filter agent issues by conversation id.
          field :conversation_id, -> { String }, optional: true, nullable: true

          # Filter agent issues by status.
          field :status, -> { ::Elevenlabs::Types::AgentIssueStatus }, optional: true, nullable: true

          # Filter agent issues by how they were raised (qa, agent, manual). Repeat the parameter to filter by multiple sources.
          field :sources, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AgentIssueSource] }, optional: true, nullable: true

          # Filter agent issues by priority. Repeat the parameter to filter by multiple priorities.
          field :priorities, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AgentIssuePriority] }, optional: true, nullable: true

          # Order by most recently created, by priority (most urgent first, then most recently created), by most recently reported (the newest report merged into the agent issue, else its creation), or by report count (most reports merged into the agent issue first, then most recently created).
          field :sort_by, -> { ::Elevenlabs::Types::AgentIssueSortBy }, optional: true, nullable: true

          # Filter agent issues by creator. Use 'agent' for agent-raised issues.
          field :owner_user_id, -> { String }, optional: true, nullable: true

          # Filter agent issues by assignee. Use 'unassigned' for issues with no assignee.
          field :assignee_user_id, -> { String }, optional: true, nullable: true

          # Filter agent issues by an exact label.
          field :label, -> { String }, optional: true, nullable: true

          # Filter agent issues merged into this issue.
          field :merged_into_issue_id, -> { String }, optional: true, nullable: true

          # Deprecated: use `merged_into_issue_id`.
          field :merged_into_ticket_id, -> { String }, optional: true, nullable: true

          # Case-insensitive free-text search across the agent issue's title, description, comments, and turn comments.
          field :search, -> { String }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

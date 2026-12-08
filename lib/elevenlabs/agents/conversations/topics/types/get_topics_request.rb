# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Topics
        module Types
          class GetTopicsRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the agent
            field :agent_id, -> { String }, optional: false, nullable: false

            # Number of top-level topic groups to return.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Column to rank topics by. Use conversations for volume, sentiment with sort_direction=asc for the most negative topics, and frustration with sort_direction=desc for the most frustrated ones. Topics with no score are always ranked last.
            field :sort_by, -> { ::Elevenlabs::Types::TopicSortBy }, optional: true, nullable: true

            # Direction to sort topics.
            field :sort_direction, -> { ::Elevenlabs::Types::SortDirection }, optional: true, nullable: true

            # Start of the window to view topics for. When set with to_unix_secs, the completed daily topic-discovery runs in the range are aggregated together, so the window scopes the metrics as well as the topic set. Floored to the start of its UTC day because runs cover whole UTC days; aggregated_run_count reports how many runs were summed. Omit both bounds to get the single latest run.
            field :from_unix_secs, -> { Integer }, optional: true, nullable: true

            # End of the window to view topics for.
            field :to_unix_secs, -> { Integer }, optional: true, nullable: true

            # Include the per-criteria evaluation breakdown on each topic's metrics. Pass false to drop it: it dominates the payload and the weighted success_rate is returned either way.
            field :include_evaluation_criteria, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

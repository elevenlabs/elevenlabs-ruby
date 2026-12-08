# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Users
      module Types
        class ListUsersRequest < ::Elevenlabs::Internal::Types::Model
          # Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
          field :agent_id, -> { String }, optional: true, nullable: true

          # Filter conversations by branch ID.
          field :branch_id, -> { String }, optional: true, nullable: true

          # Unix timestamp (in seconds) to filter conversations up to this start date.
          field :call_start_before_unix, -> { Integer }, optional: true, nullable: true

          # Unix timestamp (in seconds) to filter conversations after to this start date.
          field :call_start_after_unix, -> { Integer }, optional: true, nullable: true

          # Search/filter by user ID (exact match).
          field :search, -> { String }, optional: true, nullable: true

          # How many users to return at maximum. Defaults to 30.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # The field to sort the results by. Defaults to last_contact_unix_secs.
          field :sort_by, -> { ::Elevenlabs::Types::UsersSortBy }, optional: true, nullable: true

          # The direction to sort the results
          field :sort_direction, -> { ::Elevenlabs::Types::SortDirection }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

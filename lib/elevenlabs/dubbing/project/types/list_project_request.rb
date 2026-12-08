# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Project
      module Types
        class ListProjectRequest < ::Elevenlabs::Internal::Types::Model
          # Pass the `next_cursor` from a previous response to fetch the page after it. Omit for the first page.
          field :cursor, -> { String }, optional: true, nullable: true

          # Number of projects per page. Clamped to between 1 and 100 rather than rejected, so a larger value returns a full page.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Filter to projects in this status: `queued`, `preparing`, `ready`, or `failed`. Omit to return every status.
          field :status, -> { String }, optional: true, nullable: true

          # Sort by creation time; newest first by default.
          field :sort_direction, -> { ::Elevenlabs::Dubbing::Project::Types::ListProjectRequestSortDirection }, optional: true, nullable: true
        end
      end
    end
  end
end

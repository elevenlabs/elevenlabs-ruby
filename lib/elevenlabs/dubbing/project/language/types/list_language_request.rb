# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Project
      module Language
        module Types
          class ListLanguageRequest < ::Elevenlabs::Internal::Types::Model
            # Identifier of the parent dubbing project.
            field :project_id, -> { String }, optional: false, nullable: false

            # Pass the `next_cursor` from a previous response to fetch the page after it. Omit for the first page.
            field :cursor, -> { String }, optional: true, nullable: true

            # Number of language targets per page. Clamped to between 1 and 100 rather than rejected, so a larger value returns a full page.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Filter to targets in this status: `queued`, `processing`, `completed`, `stale`, or `failed`. Omit to return every status.
            field :status, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

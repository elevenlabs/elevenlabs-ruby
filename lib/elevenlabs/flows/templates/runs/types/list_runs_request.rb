# frozen_string_literal: true

module Elevenlabs
  module Flows
    module Templates
      module Runs
        module Types
          class ListRunsRequest < ::Elevenlabs::Internal::Types::Model
            # The ID of the template, as shown in the ElevenLabs app or by `GET /v1/flows/templates`.
            field :template_id, -> { String }, optional: false, nullable: false

            # Pagination cursor: the `next_cursor` value of the previous page's response. Omit it for the first page.
            field :cursor, -> { String }, optional: true, nullable: true

            # How many runs to return per page.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Only return runs of this template version id.
            field :version_id, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

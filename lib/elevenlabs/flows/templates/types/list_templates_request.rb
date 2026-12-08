# frozen_string_literal: true

module Elevenlabs
  module Flows
    module Templates
      module Types
        class ListTemplatesRequest < ::Elevenlabs::Internal::Types::Model
          # Pagination cursor: the `next_cursor` value of the previous page's response. Omit it for the first page.
          field :cursor, -> { String }, optional: true, nullable: true

          # How many templates to return per page. Lower than the run list's ceiling because each row expands its versions' input and output schemas.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # How many of each template's published versions to return, newest first. `has_more_versions` tells you when a template has more.
          field :versions_per_template, -> { Integer }, optional: true, nullable: true

          # Only return templates whose name or description contains this text.
          field :search, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

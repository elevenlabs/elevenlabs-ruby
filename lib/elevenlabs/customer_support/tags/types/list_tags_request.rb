# frozen_string_literal: true

module Elevenlabs
  module CustomerSupport
    module Tags
      module Types
        class ListTagsRequest < ::Elevenlabs::Internal::Types::Model
          # Only return ticket tags with these IDs.
          field :ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Whether to include archived ticket tags.
          field :include_archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Number of ticket tags to return.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

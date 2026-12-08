# frozen_string_literal: true

module Elevenlabs
  module CustomerSupport
    module Requesters
      module Types
        class ListRequestersRequest < ::Elevenlabs::Internal::Types::Model
          # Only return requesters with these IDs.
          field :ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Number of requesters to return.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

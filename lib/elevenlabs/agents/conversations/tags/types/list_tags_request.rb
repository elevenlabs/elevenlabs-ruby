# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Tags
        module Types
          class ListTagsRequest < ::Elevenlabs::Internal::Types::Model
            # How many conversation tags to return. Can not exceed 100.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

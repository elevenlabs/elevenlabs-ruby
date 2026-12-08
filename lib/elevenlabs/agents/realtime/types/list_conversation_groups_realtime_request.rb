# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Realtime
      module Types
        class ListConversationGroupsRealtimeRequest < ::Elevenlabs::Internal::Types::Model
          # How many conversation groups to return. Can not exceed 100.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # If specified, only conversation groups whose title or description contains this string (case-insensitive) are returned.
          field :search, -> { String }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

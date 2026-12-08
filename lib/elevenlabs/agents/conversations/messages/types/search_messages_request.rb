# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Messages
        module Types
          class SearchMessagesRequest < ::Elevenlabs::Internal::Types::Model
            # The search query text for semantic similarity matching
            field :text_query, -> { String }, optional: false, nullable: false

            # Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
            field :agent_id, -> { String }, optional: true, nullable: true

            # Filter conversations by branch ID.
            field :branch_id, -> { String }, optional: true, nullable: true

            # Number of results per page. Max 50.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

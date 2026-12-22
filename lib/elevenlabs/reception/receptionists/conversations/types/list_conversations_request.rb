# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Receptionists
      module Conversations
        module Types
          class ListConversationsRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the receptionist. List them with `GET /v1/reception/customer-facing-agents`.
            field :agent_id, -> { String }, optional: false, nullable: false

            # Pagination cursor from previous response
            field :cursor, -> { String }, optional: true, nullable: true

            # Number of conversations per page
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Only conversations that started after this Unix time
            field :call_start_after_unix, -> { Integer }, optional: true, nullable: true

            # Only conversations that started before this Unix time
            field :call_start_before_unix, -> { Integer }, optional: true, nullable: true

            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          end
        end
      end
    end
  end
end

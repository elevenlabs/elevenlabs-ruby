# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Conversations
      module Types
        class GetRecordingConversationsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the conversation.
          field :conversation_id, -> { String }, optional: false, nullable: false

          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
        end
      end
    end
  end
end

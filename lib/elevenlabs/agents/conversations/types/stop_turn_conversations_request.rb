# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Types
        class StopTurnConversationsRequest < ::Elevenlabs::Internal::Types::Model
          # The Conversation ID
          field :conversation_id, -> { String }, optional: false, nullable: false

          field :body, -> { ::Elevenlabs::Types::StopConversationTurnRequest }, optional: true, nullable: false
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Types
        class GetSummaryConversationsRequest < ::Elevenlabs::Internal::Types::Model
          # The id of the conversation you're taking the action on.
          field :conversation_id, -> { String }, optional: false, nullable: false

          # Maximum number of chat message turns to include inline. When the conversation has more than this, the messages are omitted and messages_omitted is set.
          field :max_messages, -> { Integer }, optional: true, nullable: true
        end
      end
    end
  end
end

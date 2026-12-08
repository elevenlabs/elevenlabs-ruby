# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Types
        class GetTurnConversationsRequest < ::Elevenlabs::Internal::Types::Model
          # The Conversation ID
          field :conversation_id, -> { String }, optional: false, nullable: false

          # The Turn ID
          field :turn_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

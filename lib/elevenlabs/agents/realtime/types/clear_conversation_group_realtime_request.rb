# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Realtime
      module Types
        class ClearConversationGroupRealtimeRequest < ::Elevenlabs::Internal::Types::Model
          # The id of a realtime conversation.
          field :conversation_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

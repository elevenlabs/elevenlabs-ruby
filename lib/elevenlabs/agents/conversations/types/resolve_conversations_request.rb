# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Types
        class ResolveConversationsRequest < ::Elevenlabs::Internal::Types::Model
          # Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
          field :agent_id, -> { String }, optional: false, nullable: false

          # A Slack message URL or a Zendesk ticket URL.
          field :reference, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

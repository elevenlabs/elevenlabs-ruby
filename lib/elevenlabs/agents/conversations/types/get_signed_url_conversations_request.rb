# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Types
        class GetSignedURLConversationsRequest < ::Elevenlabs::Internal::Types::Model
          # Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
          field :agent_id, -> { String }, optional: false, nullable: false

          # Whether to include a conversation_id with the response. If included, the conversation_signature cannot be used again.
          field :include_conversation_id, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # The ID of the branch to use
          field :branch_id, -> { String }, optional: true, nullable: true

          # The ID of the version to use
          field :version_id, -> { String }, optional: true, nullable: true

          # The environment to use for resolving environment variables (e.g. 'production', 'staging'). Defaults to 'production'.
          field :environment, -> { String }, optional: true, nullable: true

          # Whether to enable debug events. Only available for users with editor access to the agent.
          field :debug_events_request, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        end
      end
    end
  end
end

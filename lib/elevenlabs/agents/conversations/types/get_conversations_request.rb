# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Types
        class GetConversationsRequest < ::Elevenlabs::Internal::Types::Model
          # The id of the conversation you're taking the action on.
          field :conversation_id, -> { String }, optional: false, nullable: false

          # Response format. Defaults to 'json'. Set to 'opentelemetry' for an OTLP-compatible trace payload using the same structure as the post-call webhook.
          field :format, -> { ::Elevenlabs::Agents::Conversations::Types::GetConversationsRequestFormat }, optional: true, nullable: true
        end
      end
    end
  end
end

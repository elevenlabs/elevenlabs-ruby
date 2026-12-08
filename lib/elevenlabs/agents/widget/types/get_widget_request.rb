# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Widget
      module Types
        class GetWidgetRequest < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false

          # An expiring token that enables a websocket conversation to start. These can be generated for an agent using the /v1/convai/conversation/get_signed_url endpoint
          field :conversation_signature, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Types
      class DeleteAgentsRequest < ::Elevenlabs::Internal::Types::Model
        # The id of an agent. This is returned on agent creation.
        field :agent_id, -> { String }, optional: false, nullable: false

        # If set to true, the agent is deleted even if other agents use it as a subagent, and it is removed from those agents and their branches.
        field :force, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Types
      class GetAgentsRequest < ::Elevenlabs::Internal::Types::Model
        # The id of an agent. This is returned on agent creation.
        field :agent_id, -> { String }, optional: false, nullable: false

        # The ID of the agent version to use
        field :version_id, -> { String }, optional: true, nullable: true

        # The ID of the branch to use
        field :branch_id, -> { String }, optional: true, nullable: true

        # Whether to include the workflow nodes and edges generated from structured procedures. When false, the workflow contains only authored elements.
        field :include_procedure_generated_workflow_elements, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      end
    end
  end
end

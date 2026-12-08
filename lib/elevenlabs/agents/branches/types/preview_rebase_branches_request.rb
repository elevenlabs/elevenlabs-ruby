# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Branches
      module Types
        class PreviewRebaseBranchesRequest < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false

          # Unique identifier for the source branch to merge from.
          field :branch_id, -> { String }, optional: false, nullable: false

          # The ID of the branch to pull changes from. Defaults to the agent's main branch.
          field :source_branch_id, -> { String }, optional: true, nullable: true

          # Whether to include the workflow nodes and edges generated from structured procedures. When false, the workflow contains only authored elements.
          field :include_procedure_generated_workflow_elements, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        end
      end
    end
  end
end

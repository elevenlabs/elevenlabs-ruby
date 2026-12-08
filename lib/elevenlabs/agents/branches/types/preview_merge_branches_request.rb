# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Branches
      module Types
        class PreviewMergeBranchesRequest < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false

          # Unique identifier for the source branch to merge from.
          field :source_branch_id, -> { String }, optional: false, nullable: false

          # The ID of the target branch to merge into.
          field :target_branch_id, -> { String }, optional: false, nullable: false

          # When true, the preview keeps the source branch's value for every conflict, as a merge with `force` does. Without it, a merge with conflicts needs `conflict_resolutions`.
          field :force, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Whether to include the workflow nodes and edges generated from structured procedures. When false, the workflow contains only authored elements.
          field :include_procedure_generated_workflow_elements, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        end
      end
    end
  end
end

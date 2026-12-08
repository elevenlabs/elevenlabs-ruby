# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Branches
      module Types
        class BodyRebaseABranchOntoMainV1ConvaiAgentsAgentIDBranchesBranchIDRebasePost < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false
          # Unique identifier for the source branch to merge from.
          field :branch_id, -> { String }, optional: false, nullable: false
          # The ID of the branch to pull changes from. Defaults to the agent's main branch.
          field :source_branch_id, -> { String }, optional: true, nullable: true
          # Side to keep, or custom text where the conflict accepts it, for each conflict the preview reported. A merge or rebase with conflicts is rejected unless there is one for every conflict, sent with both tip ids. On a merge it can't be combined with `force`, which lets the source win every conflict instead.
          field :conflict_resolutions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ConflictResolution] }, optional: true, nullable: true
          # Tip version of the branch being rebased (`source_tip_version_id` of the rebase preview) the conflicts were resolved against. The request fails with 409 if it moved since.
          field :branch_tip_id, -> { String }, optional: true, nullable: true
          # Tip version of the branch the changes are pulled from (`source_branch_id`, the main branch by default; `target_tip_version_id` of the rebase preview) the conflicts were resolved against. The request fails with 409 if it moved since.
          field :source_tip_id, -> { String }, optional: true, nullable: true

          def self.load(str)
            coerce(::JSON.parse(str, symbolize_names: true))
          end

          def self.dump(value)
            coerced = coerce(value)
            ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
          end
        end
      end
    end
  end
end

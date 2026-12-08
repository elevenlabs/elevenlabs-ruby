# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Branches
      module Types
        class BodyMergeABranchIntoATargetBranchV1ConvaiAgentsAgentIDBranchesSourceBranchIDMergePost < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false
          # Unique identifier for the source branch to merge from.
          field :source_branch_id, -> { String }, optional: false, nullable: false
          # The ID of the target branch to merge into.
          field :target_branch_id, -> { String }, optional: false, nullable: false
          # Whether to archive the source branch after merging
          field :archive_source_branch, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Keep the source branch's value for every conflict instead of sending `conflict_resolutions`
          field :force, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Side to keep, or custom text where the conflict accepts it, for each conflict the preview reported. A merge or rebase with conflicts is rejected unless there is one for every conflict, sent with both tip ids. On a merge it can't be combined with `force`, which lets the source win every conflict instead.
          field :conflict_resolutions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ConflictResolution] }, optional: true, nullable: true
          # Source branch tip version the conflicts were resolved against (`source_tip_version_id` of the preview). The request fails with 409 if the branch moved since.
          field :source_tip_id, -> { String }, optional: true, nullable: true
          # Target branch tip version the conflicts were resolved against (`target_tip_version_id` of the preview). The request fails with 409 if the branch moved since.
          field :target_tip_id, -> { String }, optional: true, nullable: true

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

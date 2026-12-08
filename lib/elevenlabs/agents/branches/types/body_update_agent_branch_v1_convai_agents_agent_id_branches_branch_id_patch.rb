# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Branches
      module Types
        class BodyUpdateAgentBranchV1ConvaiAgentsAgentIDBranchesBranchIDPatch < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false
          # Unique identifier for the branch.
          field :branch_id, -> { String }, optional: false, nullable: false
          # New name for the branch. Must be unique within the agent.
          field :name, -> { String }, optional: true, nullable: true
          # New description for the branch. Pass an empty string to clear it.
          field :description, -> { String }, optional: true, nullable: true
          # Whether the branch should be archived
          field :is_archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
          # The protection level for the branch
          field :protection_status, -> { ::Elevenlabs::Types::BranchProtectionStatus }, optional: true, nullable: false
          # When true, rebase this branch automatically after each new version of the branch it is kept in sync with (`sync_branch_id`, main by default). Cannot be enabled on the main branch, or while this branch is more protected than a non-main branch it is kept in sync with.
          field :auto_rebase, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
          # ID of the branch to keep this branch in sync with: while `auto_rebase` is on, its new versions are pulled in automatically and commit counts compare against it. Pass the main branch's ID to sync with main again. Must be the main branch or the active branch this branch was created from (`parent_branch_id`). At most 10 branches can be kept in sync with one another in a row. Cannot be set on the main branch.
          field :sync_branch_id, -> { String }, optional: true, nullable: true

          def validate!
            ::Elevenlabs::Validator.validate_string!(name, 'name', min_length: 1, max_length: 140)
            ::Elevenlabs::Validator.validate_string!(description, 'description', max_length: 4096)
          end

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentBranchSummary < ::Elevenlabs::Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      field :agent_id, -> { String }, optional: false, nullable: false
      field :description, -> { String }, optional: false, nullable: false
      field :created_at, -> { Integer }, optional: false, nullable: false
      field :last_committed_at, -> { Integer }, optional: false, nullable: false
      field :is_archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      field :protection_status, -> { ::Elevenlabs::Types::BranchProtectionStatus }, optional: true, nullable: false
      field :auto_rebase, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Set while the branch is kept in sync with another branch: automatically (`auto_rebase`), or with a chosen branch other than main. Null otherwise.
      field :sync_status, -> { ::Elevenlabs::Types::BranchSyncStatus }, optional: true, nullable: true
      # Access information for the branch
      field :access_info, -> { ::Elevenlabs::Types::ResourceAccessInfo }, optional: true, nullable: false
      # Percentage of traffic live on the branch
      field :current_live_percentage, -> { Float }, optional: true, nullable: false
      # ID of the parent branch
      field :parent_branch_id, -> { String }, optional: true, nullable: true
      # ID of the branch `commits_ahead` and `commits_behind` compare against: the branch it was created from, or the branch it is kept in sync with while `auto_rebase` is on (main when that branch is archived). Null for main itself.
      field :base_branch_id, -> { String }, optional: true, nullable: true
      # Whether a draft exists for the branch
      field :draft_exists, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Unix seconds when the caller's draft on this branch was first created, or null when they have no draft. A draft created before last_committed_at was written against a config the branch has since moved past, so it may not reflect the current one.
      field :draft_created_at, -> { Integer }, optional: true, nullable: true
      # Whether the caller's draft on this branch was created before the branch's last commit, meaning it was written against a config the branch has since moved past and may not reflect the current one.
      field :draft_is_behind_tip, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Number of calls in the last 7 days
      field :calls7d, -> { Integer }, optional: true, nullable: false, api_name: 'calls_7d'
      # Number of commits on this branch not yet on its base branch: the branch it was created from, or the branch it is kept in sync with while `auto_rebase` is on (main when that branch is archived). Relative to their common ancestor. Null if it could not be computed (e.g. no common ancestor, or the branch history exceeds the comparison budget).
      field :commits_ahead, -> { Integer }, optional: true, nullable: true
      # Number of commits on its base branch not yet incorporated into this branch. The base branch is the branch it was created from, or the branch it is kept in sync with while `auto_rebase` is on (main when that branch is archived). Relative to their common ancestor. Null if it could not be computed (e.g. no common ancestor, or the branch history exceeds the comparison budget).
      field :commits_behind, -> { Integer }, optional: true, nullable: true
      # ID of the branch this branch's tip version was merged into, if any
      field :merged_into_branch_id, -> { String }, optional: true, nullable: true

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

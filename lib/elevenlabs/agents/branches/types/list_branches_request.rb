# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Branches
      module Types
        class ListBranchesRequest < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false

          # Whether archived branches should be included
          field :include_archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # How many results at most should be returned
          field :limit, -> { Integer }, optional: true, nullable: true

          # Page number, starting at 1. Each page holds up to `limit` branches, and `meta.total` in the response is the number of branches across all pages.
          field :page, -> { Integer }, optional: true, nullable: true

          # Whether to compute how far each branch has diverged from its base branch: the branch it was created from, or the branch it is kept in sync with while `auto_rebase` is on (commits_ahead/commits_behind). This walks the version DAG of every branch, so it is slow on agents with long histories and is off by default, leaving those fields null.
          field :include_commit_status, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        end
      end
    end
  end
end

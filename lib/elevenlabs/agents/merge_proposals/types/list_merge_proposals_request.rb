# frozen_string_literal: true

module Elevenlabs
  module Agents
    module MergeProposals
      module Types
        class ListMergeProposalsRequest < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false

          # Only return proposals with this status.
          field :status, -> { ::Elevenlabs::Types::MergeProposalStatus }, optional: true, nullable: true

          # Only return proposals with this source branch.
          field :source_branch_id, -> { String }, optional: true, nullable: true

          # Only return proposals with this target branch.
          field :target_branch_id, -> { String }, optional: true, nullable: true

          # Case-insensitive substring match over title and description.
          field :search, -> { String }, optional: true, nullable: true

          # How many results at most should be returned
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

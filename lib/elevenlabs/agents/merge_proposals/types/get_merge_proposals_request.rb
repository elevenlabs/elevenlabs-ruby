# frozen_string_literal: true

module Elevenlabs
  module Agents
    module MergeProposals
      module Types
        class GetMergeProposalsRequest < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false

          # Unique identifier for the merge_proposal.
          field :merge_proposal_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

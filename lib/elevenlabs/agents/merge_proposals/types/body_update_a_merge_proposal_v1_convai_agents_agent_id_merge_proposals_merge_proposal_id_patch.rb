# frozen_string_literal: true

module Elevenlabs
  module Agents
    module MergeProposals
      module Types
        class BodyUpdateAMergeProposalV1ConvaiAgentsAgentIDMergeProposalsMergeProposalIDPatch < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false
          # Unique identifier for the merge_proposal.
          field :merge_proposal_id, -> { String }, optional: false, nullable: false
          # New title for the merge_proposal.
          field :title, -> { String }, optional: true, nullable: true
          # New description for the merge_proposal.
          field :description, -> { String }, optional: true, nullable: true
          # Replacement list of user IDs to request a review from.
          field :requested_reviewer_user_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
          # When true, close the merge_proposal without merging.
          field :close, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_string!(title, 'title', min_length: 1, max_length: 140)
            ::Elevenlabs::Validator.validate_string!(description, 'description', max_length: 4096)
            ::Elevenlabs::Validator.validate_array!(requested_reviewer_user_ids, 'requested_reviewer_user_ids', max_items: 100)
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

# frozen_string_literal: true

module Elevenlabs
  module Agents
    module MergeProposals
      module Types
        class BodyCreateAMergeProposalV1ConvaiAgentsAgentIDMergeProposalsPost < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false
          # Branch whose changes should be merged.
          field :source_branch_id, -> { String }, optional: false, nullable: false
          # Branch that should receive the changes.
          field :target_branch_id, -> { String }, optional: false, nullable: false
          # Short title for the merge_proposal.
          field :title, -> { String }, optional: false, nullable: false
          # Optional longer description for reviewers.
          field :description, -> { String }, optional: true, nullable: false
          # User IDs to request a review from.
          field :requested_reviewer_user_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
          # Issue of this agent that the merge_proposal resolves. Merging it resolves the issue if still open.
          field :issue_id, -> { String }, optional: true, nullable: true
          # Deprecated: use `issue_id`.
          field :triage_ticket_id, -> { String }, optional: true, nullable: true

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

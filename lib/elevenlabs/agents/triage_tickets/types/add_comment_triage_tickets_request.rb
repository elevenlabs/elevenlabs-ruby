# frozen_string_literal: true

module Elevenlabs
  module Agents
    module TriageTickets
      module Types
        class AddCommentTriageTicketsRequest < ::Elevenlabs::Internal::Types::Model
          field :agentqa_ticket_id, -> { String }, optional: false, nullable: false

          field :body, -> { ::Elevenlabs::Types::AddIssueCommentRequestModel }, optional: false, nullable: false
        end
      end
    end
  end
end

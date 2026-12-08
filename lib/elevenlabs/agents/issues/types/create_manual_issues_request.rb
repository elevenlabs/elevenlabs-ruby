# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Issues
      module Types
        class CreateManualIssuesRequest < ::Elevenlabs::Internal::Types::Model
          field :agent_id, -> { String }, optional: false, nullable: false

          field :body, -> { ::Elevenlabs::Types::CreateManualIssueRequestModel }, optional: false, nullable: false
        end
      end
    end
  end
end

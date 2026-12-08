# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Issues
      module Types
        class DeleteIssuesRequest < ::Elevenlabs::Internal::Types::Model
          field :issue_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

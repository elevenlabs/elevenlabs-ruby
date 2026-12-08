# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Issues
      module Types
        class ListAssignableUsersIssuesRequest < ::Elevenlabs::Internal::Types::Model
          field :agent_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

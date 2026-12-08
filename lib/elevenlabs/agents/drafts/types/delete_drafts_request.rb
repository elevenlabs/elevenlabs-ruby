# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Drafts
      module Types
        class DeleteDraftsRequest < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false

          # The ID of the agent branch to use
          field :branch_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Workspaces
      module Team
        module Types
          class RemoveMemberTeamRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
            field :workspace_id, -> { String }, optional: false, nullable: false

            # User ID of the member to remove
            field :user_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

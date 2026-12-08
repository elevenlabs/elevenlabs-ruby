# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Team
      module Members
        module Types
          class RemoveMembersRequest < ::Elevenlabs::Internal::Types::Model
            # User ID of the member to remove
            field :user_id, -> { String }, optional: false, nullable: false

            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          end
        end
      end
    end
  end
end

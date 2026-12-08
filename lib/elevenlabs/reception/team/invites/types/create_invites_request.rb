# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Team
      module Invites
        module Types
          class CreateInvitesRequest < ::Elevenlabs::Internal::Types::Model
            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'

            field :body, -> { ::Elevenlabs::Types::CreateTeamInviteRequest }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

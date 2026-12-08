# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Staff
      module Types
        class ListStaffRequest < ::Elevenlabs::Internal::Types::Model
          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
        end
      end
    end
  end
end

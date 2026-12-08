# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Locations
      module Types
        class DeleteLocationsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the location. Returned when you create one; list them with `GET /v1/reception/locations`.
          field :location_id, -> { String }, optional: false, nullable: false

          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
        end
      end
    end
  end
end

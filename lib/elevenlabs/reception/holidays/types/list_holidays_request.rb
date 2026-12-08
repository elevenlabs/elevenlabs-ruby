# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Holidays
      module Types
        class ListHolidaysRequest < ::Elevenlabs::Internal::Types::Model
          # Filter entries overlapping from this timestamp
          field :start_unix, -> { Integer }, optional: true, nullable: true

          # Filter entries overlapping before this timestamp
          field :end_unix, -> { Integer }, optional: true, nullable: true

          # Filter by type: location, staff, or asset
          field :time_off_type, -> { ::Elevenlabs::Types::TimeOffType }, optional: true, nullable: true

          # Filter by associated resource ID (staff/asset)
          field :resource_id, -> { String }, optional: true, nullable: true

          # Filter by location ID
          field :location_id, -> { String }, optional: true, nullable: true

          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
        end
      end
    end
  end
end

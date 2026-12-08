# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Holidays
      module Types
        class DeleteHolidaysRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the holiday or time-off entry. Returned when you create one; list them with `GET /v1/reception/holidays`.
          field :holiday_id, -> { String }, optional: false, nullable: false

          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
        end
      end
    end
  end
end

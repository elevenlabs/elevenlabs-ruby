# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Workspaces
      module BillingPeriods
        module Types
          class GetBillingPeriodsRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
            field :workspace_id, -> { String }, optional: false, nullable: false

            # The latest N closed periods per workspace. Give this or `ended_after_unix`
            field :periods, -> { Integer }, optional: true, nullable: true

            # Closed periods that ended at or after this time, at most 366 days ago. Give this or `periods`
            field :ended_after_unix, -> { Integer }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

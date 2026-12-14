# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Workspaces
      module BillingPeriods
        module Types
          class ListBillingPeriodsRequest < ::Elevenlabs::Internal::Types::Model
            # The latest N closed periods per workspace. Give this or `ended_after_unix`
            field :periods, -> { Integer }, optional: true, nullable: true

            # Closed periods that ended at or after this time, at most 366 days ago. Give this or `periods`
            field :ended_after_unix, -> { Integer }, optional: true, nullable: true

            # Pagination cursor from previous response
            field :cursor, -> { String }, optional: true, nullable: true

            # Number of workspaces per page
            field :page_size, -> { Integer }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

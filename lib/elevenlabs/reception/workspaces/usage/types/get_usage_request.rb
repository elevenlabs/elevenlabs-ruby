# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Workspaces
      module Usage
        module Types
          class GetUsageRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
            field :workspace_id, -> { String }, optional: false, nullable: false

            # Start of the usage window, inclusive
            field :start_unix, -> { Integer }, optional: false, nullable: false

            # End of the usage window, exclusive
            field :end_unix, -> { Integer }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Workspaces
      module Usage
        module Types
          class ListUsageRequest < ::Elevenlabs::Internal::Types::Model
            # Start of the usage window, inclusive
            field :start_unix, -> { Integer }, optional: false, nullable: false

            # End of the usage window, exclusive
            field :end_unix, -> { Integer }, optional: false, nullable: false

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

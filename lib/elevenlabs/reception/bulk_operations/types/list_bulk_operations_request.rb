# frozen_string_literal: true

module Elevenlabs
  module Reception
    module BulkOperations
      module Types
        class ListBulkOperationsRequest < ::Elevenlabs::Internal::Types::Model
          # Pagination cursor from previous response
          field :cursor, -> { String }, optional: true, nullable: true

          # Number of bulk operations per page
          field :page_size, -> { Integer }, optional: true, nullable: true
        end
      end
    end
  end
end

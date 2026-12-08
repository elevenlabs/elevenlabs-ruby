# frozen_string_literal: true

module Elevenlabs
  module Reception
    module BulkOperations
      module Types
        class GetBulkOperationsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the bulk operation.
          field :batch_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Agents
    module BatchCalls
      module Types
        class ExportBatchCallsRequest < ::Elevenlabs::Internal::Types::Model
          field :batch_id, -> { String }, optional: false, nullable: false

          # Only export the first N recipients; used to preview the columns. Omit to export every recipient.
          field :limit, -> { Integer }, optional: true, nullable: true
        end
      end
    end
  end
end

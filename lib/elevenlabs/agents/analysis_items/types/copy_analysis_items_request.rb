# frozen_string_literal: true

module Elevenlabs
  module Agents
    module AnalysisItems
      module Types
        class CopyAnalysisItemsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the requested analysis item.
          field :analysis_item_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Agents
    module AnalysisItems
      module Types
        class DeleteAnalysisItemsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the requested analysis item.
          field :analysis_item_id, -> { String }, optional: false, nullable: false

          # If set to true, the analysis item will be deleted regardless of whether it is used by any agents and it will be removed from the dependent agents and branches.
          field :force, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        end
      end
    end
  end
end

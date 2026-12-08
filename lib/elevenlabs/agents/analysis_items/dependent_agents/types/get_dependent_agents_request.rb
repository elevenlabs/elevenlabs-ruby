# frozen_string_literal: true

module Elevenlabs
  module Agents
    module AnalysisItems
      module DependentAgents
        module Types
          class GetDependentAgentsRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the requested analysis item.
            field :analysis_item_id, -> { String }, optional: false, nullable: false

            # How many documents to return at maximum. Can not exceed 100, defaults to 30.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

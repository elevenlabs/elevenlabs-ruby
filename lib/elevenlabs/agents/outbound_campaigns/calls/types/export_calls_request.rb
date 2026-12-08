# frozen_string_literal: true

module Elevenlabs
  module Agents
    module OutboundCampaigns
      module Calls
        module Types
          class ExportCallsRequest < ::Elevenlabs::Internal::Types::Model
            field :campaign_id, -> { String }, optional: false, nullable: false

            # Only export the first N calls; used to preview the columns. Omit to export every call.
            field :limit, -> { Integer }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

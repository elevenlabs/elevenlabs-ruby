# frozen_string_literal: true

module Elevenlabs
  module Agents
    module OutboundCampaigns
      module Calls
        module Types
          class ListCallsRequest < ::Elevenlabs::Internal::Types::Model
            field :campaign_id, -> { String }, optional: false, nullable: false

            # How many items to return at most.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Only this lead's calls.
            field :lead_id, -> { String }, optional: true, nullable: true

            # Only calls in this status.
            field :status, -> { ::Elevenlabs::Types::CallStatus }, optional: true, nullable: true

            # Only calls that ended in one of these results.
            field :call_result, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::CallResult] }, optional: true, nullable: true

            # Only messages at this delivery stage. Message campaigns only.
            field :stage, -> { ::Elevenlabs::Agents::OutboundCampaigns::Calls::Types::ListCallsRequestStage }, optional: true, nullable: true

            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

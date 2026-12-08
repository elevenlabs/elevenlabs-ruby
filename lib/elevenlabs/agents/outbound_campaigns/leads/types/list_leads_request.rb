# frozen_string_literal: true

module Elevenlabs
  module Agents
    module OutboundCampaigns
      module Leads
        module Types
          class ListLeadsRequest < ::Elevenlabs::Internal::Types::Model
            field :campaign_id, -> { String }, optional: false, nullable: false

            # How many items to return at most.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Only leads whose ID, user ID or phone number contains this text.
            field :search, -> { String }, optional: true, nullable: true

            # `in_progress` for leads still being called, `finished` for leads that won't be called again.
            field :status, -> { ::Elevenlabs::Agents::OutboundCampaigns::Leads::Types::ListLeadsRequestStatus }, optional: true, nullable: true

            # Only leads that finished in one of these ways.
            field :disposition, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TerminalDisposition] }, optional: true, nullable: true

            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

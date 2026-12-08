# frozen_string_literal: true

module Elevenlabs
  module Agents
    module OutboundCampaigns
      module Types
        class ListOutboundCampaignsRequest < ::Elevenlabs::Internal::Types::Model
          # How many items to return at most.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Only campaigns in one of these statuses.
          field :status, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::CampaignStatus] }, optional: true, nullable: true

          # Only campaigns run by this agent.
          field :agent_id, -> { String }, optional: true, nullable: true

          # Only campaigns on this channel.
          field :channel, -> { ::Elevenlabs::Types::OutboundChannel }, optional: true, nullable: true

          # Only voice or only message campaigns.
          field :mode, -> { ::Elevenlabs::Agents::OutboundCampaigns::Types::ListOutboundCampaignsRequestMode }, optional: true, nullable: true

          # Only campaigns whose name contains this text, or whose ID is exactly this text.
          field :search, -> { String }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

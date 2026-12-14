# frozen_string_literal: true

module Elevenlabs
  module Types
    class DeleteV1SupportTicketsTicketIdRequest < ::Elevenlabs::Internal::Types::Model
      field :ticket_id, -> { String }, optional: false, nullable: false
    end
  end
end

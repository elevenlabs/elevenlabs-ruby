# frozen_string_literal: true

module Elevenlabs
  module Webhooks
    module Types
      class RedeliverWebhooksRequest < ::Elevenlabs::Internal::Types::Model
        # The ID of the webhook.
        field :webhook_id, -> { String }, optional: false, nullable: false

        # The ID of the delivery to send again.
        field :delivery_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end

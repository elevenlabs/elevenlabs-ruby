# frozen_string_literal: true

module Elevenlabs
  module Productions
    module Orders
      module Types
        class SubmitOrdersRequest < ::Elevenlabs::Internal::Types::Model
          # The ID of the order.
          field :order_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

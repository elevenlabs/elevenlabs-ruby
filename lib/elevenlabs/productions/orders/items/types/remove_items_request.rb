# frozen_string_literal: true

module Elevenlabs
  module Productions
    module Orders
      module Items
        module Types
          class RemoveItemsRequest < ::Elevenlabs::Internal::Types::Model
            # The ID of the order.
            field :order_id, -> { String }, optional: false, nullable: false

            # The ID of the order item.
            field :item_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

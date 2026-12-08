# frozen_string_literal: true

module Elevenlabs
  module Productions
    module Orders
      module Media
        module Types
          class GetMediaRequest < ::Elevenlabs::Internal::Types::Model
            # The ID of the order.
            field :order_id, -> { String }, optional: false, nullable: false

            # The ID of the media file.
            field :media_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

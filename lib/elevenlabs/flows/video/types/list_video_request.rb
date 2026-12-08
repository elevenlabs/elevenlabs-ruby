# frozen_string_literal: true

module Elevenlabs
  module Flows
    module Video
      module Types
        class ListVideoRequest < ::Elevenlabs::Internal::Types::Model
          # Pagination cursor: the `next_cursor` value of the previous page's response. Omit it for the first page.
          field :cursor, -> { String }, optional: true, nullable: true

          # How many generations to return per page.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Only return generations with this lifecycle status.
          field :status, -> { ::Elevenlabs::Flows::Video::Types::ListVideoRequestStatus }, optional: true, nullable: true

          # Only return generations of this model.
          field :model_id, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

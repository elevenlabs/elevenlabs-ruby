# frozen_string_literal: true

module Elevenlabs
  module Assets
    module Types
      class ListAssetsRequest < ::Elevenlabs::Internal::Types::Model
        # Number of assets to return.
        field :page_size, -> { Integer }, optional: true, nullable: true

        # Token from a previous response's `next_cursor`. Omit to fetch the first page.
        field :cursor, -> { String }, optional: true, nullable: true

        # Optional free-text search filter over asset names.
        field :search, -> { String }, optional: true, nullable: true
      end
    end
  end
end

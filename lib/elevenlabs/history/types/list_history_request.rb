# frozen_string_literal: true

module Elevenlabs
  module History
    module Types
      class ListHistoryRequest < ::Elevenlabs::Internal::Types::Model
        # How many history items to return at maximum. Can not exceed 1000, defaults to 100.
        field :page_size, -> { Integer }, optional: true, nullable: true

        # After which ID to start fetching, use this parameter to paginate across a large collection of history items. In case this parameter is not provided history items will be fetched starting from the most recently created one ordered descending by their creation date.
        field :start_after_history_item_id, -> { String }, optional: true, nullable: true

        # ID of the voice to be filtered for. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
        field :voice_id, -> { String }, optional: true, nullable: true

        # Search term used for filtering history items. If provided, source becomes required.
        field :model_id, -> { String }, optional: true, nullable: true

        # Unix timestamp to filter history items before this date (exclusive).
        field :date_before_unix, -> { Integer }, optional: true, nullable: true

        # Unix timestamp to filter history items after this date (inclusive).
        field :date_after_unix, -> { Integer }, optional: true, nullable: true

        # Sort direction for the results.
        field :sort_direction, -> { ::Elevenlabs::History::Types::ListHistoryRequestSortDirection }, optional: true, nullable: true

        # search term used for filtering
        field :search, -> { String }, optional: true, nullable: true

        # Source of the generated history item
        field :source, -> { ::Elevenlabs::History::Types::ListHistoryRequestSource }, optional: true, nullable: true

        # Sources of the generated history items, matching any of them. Cannot be combined with source.
        field :sources, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::History::Types::ListHistoryRequestSourcesItem] }, optional: true, nullable: true
      end
    end
  end
end

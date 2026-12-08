# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Types
      class ListDubbingRequest < ::Elevenlabs::Internal::Types::Model
        # Used for fetching next page. Cursor is returned in the response.
        field :cursor, -> { String }, optional: true, nullable: true

        # How many dubs to return at maximum. Can not exceed 200, defaults to 100.
        field :page_size, -> { Integer }, optional: true, nullable: true

        # What state the dub is currently in.
        field :dubbing_status, -> { ::Elevenlabs::Dubbing::Types::ListDubbingRequestDubbingStatus }, optional: true, nullable: true

        # Filter by dubbing status.
        field :dubbing_statuses, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Dubbing::Types::ListDubbingRequestDubbingStatusesItem] }, optional: true, nullable: true

        # Filter by dubbing model generation.
        field :dubbing_models, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Dubbing::Types::ListDubbingRequestDubbingModelsItem] }, optional: true, nullable: true

        # Filter by target language code.
        field :target_language_codes, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

        # Filter by dubbing creation source.
        field :creation_sources, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Dubbing::Types::ListDubbingRequestCreationSourcesItem] }, optional: true, nullable: true

        # Filters who created the resources being listed, whether it was the user running the request or someone else that shared the resource with them.
        field :filter_by_creator, -> { ::Elevenlabs::Dubbing::Types::ListDubbingRequestFilterByCreator }, optional: true, nullable: true

        # The field to use for ordering results from this query.
        field :order_by, -> { ::Elevenlabs::Dubbing::Types::ListDubbingRequestOrderBy }, optional: true, nullable: true

        # The order direction to use for results from this query.
        field :order_direction, -> { ::Elevenlabs::Dubbing::Types::ListDubbingRequestOrderDirection }, optional: true, nullable: true
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Types
      class SearchVoicesRequest < ::Elevenlabs::Internal::Types::Model
        # The next page token to use for pagination. Returned from the previous request. Use this in combination with the has_more flag for reliable pagination.
        field :next_page_token, -> { String }, optional: true, nullable: true

        # How many voices to return at maximum. Can not exceed 100, defaults to 10. Page 0 may include more voices due to default voices being included.
        field :page_size, -> { Integer }, optional: true, nullable: true

        # Search term to filter voices by. Searches in name, description, labels, category.
        field :search, -> { String }, optional: true, nullable: true

        # Which field to sort by, one of 'created_at_unix' or 'name'. 'created_at_unix' may not be available for older voices.
        field :sort, -> { String }, optional: true, nullable: true

        # Which direction to sort the voices in. 'asc' or 'desc'.
        field :sort_direction, -> { String }, optional: true, nullable: true

        # Type of the voice to filter by. One of 'personal', 'community', 'default', 'workspace', 'non-default', 'non-community', 'saved'. 'non-default' is equal to all but 'default'. 'non-community' is equal to 'personal' and 'workspace' combined (excludes library copies). 'saved' is equal to non-default, but includes default voices if they have been added to a collection.
        field :voice_type, -> { String }, optional: true, nullable: true

        # Category of the voice to filter by. One of 'premade', 'cloned', 'generated', 'professional'
        field :category, -> { String }, optional: true, nullable: true

        # State of the voice's fine tuning to filter by. Applicable only to professional voices clones. One of 'draft', 'not_verified', 'not_started', 'queued', 'fine_tuning', 'fine_tuned', 'failed', 'delayed'
        field :fine_tuning_state, -> { String }, optional: true, nullable: true

        # Collection ID to filter voices by.
        field :collection_id, -> { String }, optional: true, nullable: true

        # Gender used for filtering, based on the voice's 'gender' label.
        field :gender, -> { String }, optional: true, nullable: true

        # Age used for filtering, based on the voice's 'age' label.
        field :age, -> { String }, optional: true, nullable: true

        # Languages used for filtering, based on the voice's 'language' label. Voices matching any of the given languages are returned.
        field :language, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

        # Accent used for filtering, based on the voice's 'accent' label.
        field :accent, -> { String }, optional: true, nullable: true

        # Use cases used for filtering, based on the voice's 'use_case' label. Voices matching any of the given use cases are returned.
        field :use_cases, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

        # Filter to voices whose sharing notice period is at least the given number of days.
        field :min_notice_period_days, -> { Integer }, optional: true, nullable: true

        # Whether to include voices that have a custom sharing rate. Defaults to including them.
        field :include_custom_rates, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # Whether to include voices that have live moderation enabled. Defaults to including them.
        field :include_live_moderated, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # When true, only return studio-quality voices (those whose category is 'high_quality').
        field :high_quality, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # Whether to include the total count of voices found in the response. NOTE: The total_count value is a live snapshot and may change between requests as users create, modify, or delete voices. For pagination, rely on the has_more flag instead. Only enable this when you actually need the total count (e.g., for display purposes), as it incurs a performance cost.
        field :include_total_count, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # Voice IDs to lookup by. Maximum 100 voice IDs.
        field :voice_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      end
    end
  end
end

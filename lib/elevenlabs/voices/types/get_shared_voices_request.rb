# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Types
      class GetSharedVoicesRequest < ::Elevenlabs::Internal::Types::Model
        # How many shared voices to return at maximum. Can not exceed 100, defaults to 30.
        field :page_size, -> { Integer }, optional: true, nullable: true

        # Voice category used for filtering
        field :category, -> { ::Elevenlabs::Voices::Types::GetSharedVoicesRequestCategory }, optional: true, nullable: true

        # Gender used for filtering
        field :gender, -> { String }, optional: true, nullable: true

        # Age used for filtering
        field :age, -> { String }, optional: true, nullable: true

        # Accent used for filtering
        field :accent, -> { String }, optional: true, nullable: true

        # Language used for filtering
        field :language, -> { String }, optional: true, nullable: true

        # Locale used for filtering
        field :locale, -> { String }, optional: true, nullable: true

        # Search term used for filtering
        field :search, -> { String }, optional: true, nullable: true

        # Use-case used for filtering
        field :use_cases, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

        # Search term used for filtering
        field :descriptives, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

        # Filter featured voices
        field :featured, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # Filter voices with a minimum notice period of the given number of days.
        field :min_notice_period_days, -> { Integer }, optional: true, nullable: true

        # Include/exclude voices with custom rates
        field :include_custom_rates, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # Include/exclude voices that are live moderated
        field :include_live_moderated, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # Filter voices that are enabled for the reader app
        field :reader_app_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

        # Filter voices by public owner ID
        field :owner_id, -> { String }, optional: true, nullable: true

        # Sort criteria. Must be one of: created_date, usage_character_count_1y, trending, cloned_by_count.
        field :sort, -> { ::Elevenlabs::Voices::Types::GetSharedVoicesRequestSort }, optional: true, nullable: true

        field :page, -> { Integer }, optional: true, nullable: true
      end
    end
  end
end

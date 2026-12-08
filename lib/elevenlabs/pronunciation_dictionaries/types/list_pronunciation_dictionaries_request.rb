# frozen_string_literal: true

module Elevenlabs
  module PronunciationDictionaries
    module Types
      class ListPronunciationDictionariesRequest < ::Elevenlabs::Internal::Types::Model
        # Used for fetching next page. Cursor is returned in the response.
        field :cursor, -> { String }, optional: true, nullable: true

        # How many pronunciation dictionaries to return at maximum. Can not exceed 100, defaults to 30.
        field :page_size, -> { Integer }, optional: true, nullable: true

        # Which field to sort by, one of 'created_at_unix' or 'name'.
        field :sort, -> { ::Elevenlabs::PronunciationDictionaries::Types::ListPronunciationDictionariesRequestSort }, optional: true, nullable: true

        # Which direction to sort the voices in. 'ascending' or 'descending'.
        field :sort_direction, -> { String }, optional: true, nullable: true

        # Whether to include archived pronunciation dictionaries in the response.
        field :include_archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      end
    end
  end
end

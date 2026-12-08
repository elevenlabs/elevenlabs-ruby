# frozen_string_literal: true

module Elevenlabs
  module Types
    class SectionSource < ::Elevenlabs::Internal::Types::Model
      # The ID of the song to source the section from. You can find the song ID in the response headers when you generate a song.
      field :song_id, -> { String }, optional: false, nullable: false
      field :range, -> { ::Elevenlabs::Types::TimeRange }, optional: false, nullable: false
      # The ranges to exclude from the 'range'.
      field :negative_ranges, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TimeRange] }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(song_id, 'song_id', min_length: 1, max_length: 100)
        ::Elevenlabs::Validator.validate_array!(negative_ranges, 'negative_ranges', max_items: 10)
      end

      def self.load(str)
        coerce(::JSON.parse(str, symbolize_names: true))
      end

      def self.dump(value)
        coerced = coerce(value)
        ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
      end
    end
  end
end

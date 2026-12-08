# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetPronunciationDictionariesMetadataResponseModel < ::Elevenlabs::Internal::Types::Model
      # A list of pronunciation dictionaries and their metadata.
      field :pronunciation_dictionaries, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::GetPronunciationDictionaryMetadataResponse] }, optional: false, nullable: false
      # The next cursor to use for pagination.
      field :next_cursor, -> { String }, optional: true, nullable: true
      # Whether there are more pronunciation dictionaries to fetch.
      field :has_more, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

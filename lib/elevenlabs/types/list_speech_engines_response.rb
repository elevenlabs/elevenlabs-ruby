# frozen_string_literal: true

module Elevenlabs
  module Types
    class ListSpeechEnginesResponse < ::Elevenlabs::Internal::Types::Model
      # The speech engines matching the query
      field :speech_engines, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SpeechEngineSummaryResponse] }, optional: false, nullable: false
      # Cursor for fetching the next page
      field :next_cursor, -> { String }, optional: true, nullable: true
      # Whether there are more results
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

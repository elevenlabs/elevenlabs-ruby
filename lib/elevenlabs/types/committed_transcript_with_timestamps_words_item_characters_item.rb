# frozen_string_literal: true

module Elevenlabs
  module Types
    class CommittedTranscriptWithTimestampsWordsItemCharactersItem < ::Elevenlabs::Internal::Types::Model
      # The character that was transcribed.
      field :text, -> { String }, optional: false, nullable: false
      # The start time of the character in seconds.
      field :start, -> { Float }, optional: true, nullable: true
      # The end time of the character in seconds.
      field :end_, -> { Float }, optional: true, nullable: true, api_name: 'end'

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # Model representing a single word with its timing information from the aligner.
    class ForcedAlignmentWordResponseModel < ::Elevenlabs::Internal::Types::Model
      # The word that was transcribed.
      field :text, -> { String }, optional: false, nullable: false
      # The start time of the word in seconds.
      field :start, -> { Float }, optional: false, nullable: false
      # The end time of the word in seconds.
      field :end_, -> { Float }, optional: false, nullable: false, api_name: 'end'
      # The average alignment loss/confidence score for this word, calculated from its constituent characters.
      field :loss, -> { Float }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class ChapterStatisticsResponse < ::Elevenlabs::Internal::Types::Model
      # The number of unconverted characters.
      field :characters_unconverted, -> { Integer }, optional: false, nullable: false
      # The number of converted characters.
      field :characters_converted, -> { Integer }, optional: false, nullable: false
      # The number of converted paragraphs.
      field :paragraphs_converted, -> { Integer }, optional: false, nullable: false
      # The number of unconverted paragraphs.
      field :paragraphs_unconverted, -> { Integer }, optional: false, nullable: false
      # The number of credits needed to convert the remaining paragraphs.
      field :credits_needed_to_convert, -> { Integer }, optional: true, nullable: true
      # Per-voice breakdown of character counts.
      field :voice_statistics, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VoiceStatisticsResponseModel] }, optional: true, nullable: true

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

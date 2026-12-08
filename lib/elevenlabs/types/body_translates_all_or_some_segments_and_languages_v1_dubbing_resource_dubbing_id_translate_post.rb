# frozen_string_literal: true

module Elevenlabs
  module Types
    class BodyTranslatesAllOrSomeSegmentsAndLanguagesV1DubbingResourceDubbingIDTranslatePost < ::Elevenlabs::Internal::Types::Model
      # Translate only this list of segments.
      field :segments, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # Translate only these languages for each segment.
      field :languages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: true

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

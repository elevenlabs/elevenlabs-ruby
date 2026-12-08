# frozen_string_literal: true

module Elevenlabs
  module Types
    # One segment of a source transcript.
    class DubbingTranscriptSegment < ::Elevenlabs::Internal::Types::Model
      # Stable identifier of the segment, used to address it in edit requests.
      field :id, -> { String }, optional: false, nullable: false
      # The transcribed text of the segment.
      field :text, -> { String }, optional: false, nullable: false
      # Identifier of the segment's speaker.
      field :speaker_id, -> { String }, optional: false, nullable: false
      # Start time of the segment, in seconds.
      field :start_s, -> { Float }, optional: false, nullable: false
      # End time of the segment, in seconds.
      field :end_s, -> { Float }, optional: false, nullable: false
      # The caller-supplied external ID for this segment, if one was provided.
      field :external_id, -> { String }, optional: true, nullable: true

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

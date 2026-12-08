# frozen_string_literal: true

module Elevenlabs
  module Types
    # The result of a bulk target edit: the updated segments and the new revision.
    class DubbingBulkTargetSegmentUpdateResponse < ::Elevenlabs::Internal::Types::Model
      # The edited target segments in their updated state.
      field :segments, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DubbingTargetTranscriptSegment] }, optional: false, nullable: false
      # The target's revision after the edits.
      field :revision, -> { Integer }, optional: false, nullable: false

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

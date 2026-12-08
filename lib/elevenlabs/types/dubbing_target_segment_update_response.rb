# frozen_string_literal: true

module Elevenlabs
  module Types
    # The result of a target-translation edit: the updated segment and the new revision.
    class DubbingTargetSegmentUpdateResponse < ::Elevenlabs::Internal::Types::Model
      # One segment of a target transcript: a source segment plus its translation.
      field :segment, -> { ::Elevenlabs::Types::DubbingTargetTranscriptSegment }, optional: false, nullable: false
      # The target's revision after this edit.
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

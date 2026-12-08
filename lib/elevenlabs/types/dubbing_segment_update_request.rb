# frozen_string_literal: true

module Elevenlabs
  module Types
    # A partial update to a source segment; omitted fields are left unchanged.
    class DubbingSegmentUpdateRequest < ::Elevenlabs::Internal::Types::Model
      # New text for the segment.
      field :text, -> { String }, optional: true, nullable: true
      # New speaker ID for the segment.
      field :speaker_id, -> { String }, optional: true, nullable: true
      # New start time, in seconds.
      field :start_s, -> { Float }, optional: true, nullable: true
      # New end time, in seconds.
      field :end_s, -> { Float }, optional: true, nullable: true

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

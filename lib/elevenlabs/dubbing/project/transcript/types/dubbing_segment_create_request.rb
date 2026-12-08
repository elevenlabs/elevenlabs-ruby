# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Project
      module Transcript
        module Types
          # A new source segment; its ID and word-level alignment are assigned by the server.
          class DubbingSegmentCreateRequest < ::Elevenlabs::Internal::Types::Model
            # Identifier of the dubbing project.
            field :project_id, -> { String }, optional: false, nullable: false
            # The text of the new segment.
            field :text, -> { String }, optional: false, nullable: false
            # Identifier of the segment's speaker.
            field :speaker_id, -> { String }, optional: false, nullable: false
            # Start time of the segment, in seconds.
            field :start_s, -> { Float }, optional: false, nullable: false
            # End time of the segment, in seconds.
            field :end_s, -> { Float }, optional: false, nullable: false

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
    end
  end
end

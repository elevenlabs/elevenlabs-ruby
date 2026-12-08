# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Project
      module Transcript
        module Types
          class DeleteSegmentTranscriptRequest < ::Elevenlabs::Internal::Types::Model
            # Identifier of the dubbing project.
            field :project_id, -> { String }, optional: false, nullable: false

            # Identifier of the segment to remove.
            field :segment_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

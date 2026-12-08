# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Projects
      module Chapters
        module Snapshots
          module Types
            class GetSnapshotsRequest < ::Elevenlabs::Internal::Types::Model
              # The ID of the Studio project.
              field :project_id, -> { String }, optional: false, nullable: false

              # The ID of the chapter.
              field :chapter_id, -> { String }, optional: false, nullable: false

              # The ID of the chapter snapshot.
              field :chapter_snapshot_id, -> { String }, optional: false, nullable: false
            end
          end
        end
      end
    end
  end
end

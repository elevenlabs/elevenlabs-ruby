# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Projects
      module Snapshots
        module Types
          class StreamArchiveSnapshotsRequest < ::Elevenlabs::Internal::Types::Model
            # The ID of the project to be used. You can use the [List projects](/docs/api-reference/studio/get-projects) endpoint to list all the available projects.
            field :project_id, -> { String }, optional: false, nullable: false

            # The ID of the Studio project snapshot.
            field :project_snapshot_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

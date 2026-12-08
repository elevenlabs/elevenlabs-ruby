# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Projects
      module Chapters
        module Snapshots
          module Types
            class BodyStreamChapterAudioV1StudioProjectsProjectIDChaptersChapterIDSnapshotsChapterSnapshotIDStreamPost < ::Elevenlabs::Internal::Types::Model
              # The ID of the project to be used. You can use the [List projects](/docs/api-reference/studio/get-projects) endpoint to list all the available projects.
              field :project_id, -> { String }, optional: false, nullable: false
              # The ID of the chapter to be used. You can use the [List project chapters](/docs/api-reference/studio/get-chapters) endpoint to list all the available chapters.
              field :chapter_id, -> { String }, optional: false, nullable: false
              # The ID of the chapter snapshot to be used. You can use the [List project chapter snapshots](/docs/api-reference/studio/get-snapshots) endpoint to list all the available snapshots.
              field :chapter_snapshot_id, -> { String }, optional: false, nullable: false
              # Whether to convert the audio to mpeg format.
              field :convert_to_mpeg, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
end

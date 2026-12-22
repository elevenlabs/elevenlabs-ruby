# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Projects
      module Chapters
        module Types
          class ConvertChaptersRequest < ::Elevenlabs::Internal::Types::Model
            # The ID of the project to be used. You can use the [List projects](/docs/api-reference/studio/get-projects) endpoint to list all the available projects.
            field :project_id, -> { String }, optional: false, nullable: false

            # The ID of the chapter to be used. You can use the [List project chapters](/docs/api-reference/studio/get-chapters) endpoint to list all the available chapters.
            field :chapter_id, -> { String }, optional: false, nullable: false

            # Whether to also regenerate the converted paragraphs whose audio no longer matches the current settings.
            field :regenerate_outdated, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

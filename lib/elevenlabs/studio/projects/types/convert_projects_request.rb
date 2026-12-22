# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Projects
      module Types
        class ConvertProjectsRequest < ::Elevenlabs::Internal::Types::Model
          # The ID of the project to be used. You can use the [List projects](/docs/api-reference/studio/get-projects) endpoint to list all the available projects.
          field :project_id, -> { String }, optional: false, nullable: false

          # Whether to also regenerate the converted paragraphs whose audio no longer matches the current settings.
          field :regenerate_outdated, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Projects
      module Types
        class GetProjectsRequest < ::Elevenlabs::Internal::Types::Model
          # The ID of the project to be used. You can use the [List projects](/docs/api-reference/studio/get-projects) endpoint to list all the available projects.
          field :project_id, -> { String }, optional: false, nullable: false

          # The share ID of the project
          field :share_id, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

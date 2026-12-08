# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Tests
      module Folders
        module Types
          class DeleteFoldersRequest < ::Elevenlabs::Internal::Types::Model
            # The folder ID.
            field :folder_id, -> { String }, optional: false, nullable: false

            # Force delete. Required for deleting non-empty folders.
            field :force, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

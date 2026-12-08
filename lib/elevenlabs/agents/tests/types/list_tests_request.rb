# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Tests
      module Types
        class ListTestsRequest < ::Elevenlabs::Internal::Types::Model
          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true

          # How many Tests to return at maximum. Can not exceed 100, defaults to 30.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Search query to filter tests and folders by name.
          field :search, -> { String }, optional: true, nullable: true

          # Filter by parent folder ID. Use 'root' to get items in the root folder.
          field :parent_folder_id, -> { String }, optional: true, nullable: true

          # If present, the endpoint will return only tests/folders of the given types.
          field :types, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TestType] }, optional: true, nullable: true

          # Deprecated. Use the `types` query param and include `folder` instead.
          field :include_folders, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Sort mode for listing tests. Use 'folders_first' to place folders before tests.
          field :sort_mode, -> { ::Elevenlabs::Agents::Tests::Types::ListTestsRequestSortMode }, optional: true, nullable: true

          # Filter test visibility. Use `shared_with_me` to return only tests/folders shared with the current user that they did not create.
          field :sharing_mode, -> { ::Elevenlabs::Types::TestSharingMode }, optional: true, nullable: true

          # Filter tests and folders by creator user ID. Use '@me' to refer to the authenticated user.
          field :created_by_user_id, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

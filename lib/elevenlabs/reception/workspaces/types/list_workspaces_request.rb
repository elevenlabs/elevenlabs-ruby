# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Workspaces
      module Types
        class ListWorkspacesRequest < ::Elevenlabs::Internal::Types::Model
          # Pagination cursor from previous response
          field :cursor, -> { String }, optional: true, nullable: true

          # Number of workspaces per page
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Case-insensitive substring of the business name
          field :search, -> { String }, optional: true, nullable: true

          # Order of the workspaces, newest first by default
          field :sort, -> { ::Elevenlabs::Types::ResellerWorkspaceSort }, optional: true, nullable: true
        end
      end
    end
  end
end

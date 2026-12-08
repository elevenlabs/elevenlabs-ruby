# frozen_string_literal: true

module Elevenlabs
  module Workspace
    module Resources
      module Types
        class GetResourcesRequest < ::Elevenlabs::Internal::Types::Model
          # The ID of the target resource.
          field :resource_id, -> { String }, optional: false, nullable: false

          # Resource type of the target resource.
          field :resource_type, -> { ::Elevenlabs::Types::WorkspaceResourceType }, optional: false, nullable: false
        end
      end
    end
  end
end

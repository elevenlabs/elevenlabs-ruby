# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Products
      module Types
        class ListProductsRequest < ::Elevenlabs::Internal::Types::Model
          # Only products filed under the group with this label.
          field :group, -> { String }, optional: true, nullable: true

          # Only active (`true`) or inactive (`false`) products.
          field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
        end
      end
    end
  end
end

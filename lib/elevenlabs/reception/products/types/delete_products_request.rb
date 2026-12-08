# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Products
      module Types
        class DeleteProductsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the product. Returned when you create one; list them with `GET /v1/reception/products`.
          field :product_id, -> { String }, optional: false, nullable: false

          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
        end
      end
    end
  end
end

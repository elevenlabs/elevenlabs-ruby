# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Services
      module Types
        class ListServicesRequest < ::Elevenlabs::Internal::Types::Model
          # Only services this staff member performs.
          field :staff_id, -> { String }, optional: true, nullable: true

          # Only services that book this asset.
          field :asset_id, -> { String }, optional: true, nullable: true

          # Only active (`true`) or inactive (`false`) services.
          field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Only services of this kind.
          field :kind, -> { ::Elevenlabs::Types::ReceptionServiceKind }, optional: true, nullable: true

          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
        end
      end
    end
  end
end

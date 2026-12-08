# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Assets
      module Types
        class ReceptionUpdateAssetRequestPatch < ::Elevenlabs::Internal::Types::Model
          # ID of the asset. Returned when you create one; list them with `GET /v1/reception/assets`.
          field :asset_id, -> { String }, optional: false, nullable: false
          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          # Group memberships for this item. Each entry carries the group label and the item's 0-based rank within that group.
          field :groups, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionGroupMembership] }, optional: true, nullable: false
          # Display position among items with no group; `null` sorts last. Change it with the reorder endpoint.
          field :ungrouped_rank, -> { Integer }, optional: true, nullable: true
          field :name, -> { String }, optional: true, nullable: false
          field :description, -> { String }, optional: true, nullable: false
          # Whether the asset can be booked. Inactive assets keep their booking history.
          field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Custom availability hours for this asset. Null means follow the assigned location's operating_hours (requires location_id).
          field :available_hours, -> { ::Elevenlabs::Types::WorkingHours }, optional: true, nullable: false
          # URL of a photo of the asset.
          field :photo_url, -> { String }, optional: true, nullable: true
          # Location this asset belongs to; empty means available at all locations.
          field :location_id, -> { String }, optional: true, nullable: true
          field :customer_facing_name, -> { String }, optional: true, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_string!(photo_url, 'photo_url', min_length: 1, max_length: 2083)
          end

          def self.load(str)
            coerce(::JSON.parse(str, symbolize_names: true))
          end

          def self.dump(value)
            coerced = coerce(value)
            ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
          end
        end
      end
    end
  end
end

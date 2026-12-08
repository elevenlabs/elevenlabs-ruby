# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Locations
      module Types
        class ReceptionLocationRequestPatch < ::Elevenlabs::Internal::Types::Model
          # ID of the location. Returned when you create one; list them with `GET /v1/reception/locations`.
          field :location_id, -> { String }, optional: false, nullable: false
          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          field :name, -> { String }, optional: true, nullable: false
          field :address, -> { String }, optional: true, nullable: false
          field :notes, -> { String }, optional: true, nullable: false
          # Per-location operating hours. On create, omit to have the server prefill from the most recently added active location.
          field :operating_hours, -> { ::Elevenlabs::Types::WorkingHours }, optional: true, nullable: false
          field :customer_facing_name, -> { String }, optional: true, nullable: false
          # Maximum number of appointments that may overlap at this location at a single instant. Only enforced while the booking page setting concurrent_limit_enabled is on.
          field :max_concurrent_appointments, -> { Integer }, optional: true, nullable: false
          # Whether the location is active. Inactive locations take no bookings.
          field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

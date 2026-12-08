# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Services
      module Types
        class ReceptionCreateServiceRequest < ::Elevenlabs::Internal::Types::Model
          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          # Whether a catalog item's price and duration are known up front.
          #
          # - `fixed`: the catalog price and duration apply (the default).
          # - `quote`: neither is known until the owner has seen the job. The
          #   receptionist collects intake answers and files a quote request instead
          #   of booking a slot or taking an order.
          field :pricing_mode, -> { ::Elevenlabs::Types::PricingMode }, optional: true, nullable: false
          # Questions the agent asks before booking or ordering this item. Required for a useful `pricing_mode='quote'` item -- without them a quote request arrives with nothing to price -- but also valid on fixed-price items that need extra detail (current hair color before a dye job, allergies before a treatment).
          field :intake_questions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionIntakeQuestion] }, optional: true, nullable: false
          # Group memberships for this item. Each entry carries the group label and the item's 0-based rank within that group.
          field :groups, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionGroupMembership] }, optional: true, nullable: false
          # Display position among items with no group; `null` sorts last. Change it with the reorder endpoint.
          field :ungrouped_rank, -> { Integer }, optional: true, nullable: true
          field :name, -> { String }, optional: false, nullable: false
          field :description, -> { String }, optional: true, nullable: false
          # Bookable options for this service. Always non-empty; `variants[0]` is the default option shown when callers don't pick a specific variant. Each entry has its own duration and (optional) price, and uniqueness is keyed by duration.
          field :variants, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionServiceVariant] }, optional: true, nullable: false
          # What a service books.
          #
          # - `classic`: a staff-delivered service (haircut, consultation, massage, ...).
          # - `rental`: an asset reservation (court, room, equipment).
          # - `group`: seats in a multi-participant session (class, workshop, tour).
          field :kind, -> { ::Elevenlabs::Types::ReceptionServiceKind }, optional: true, nullable: false
          # Turnover/cleanup time reserved after each booking. Applies to every service kind; default 0 means no buffer.
          field :buffer_minutes, -> { Integer }, optional: true, nullable: false
          # Where a classic service is delivered.
          field :service_location, -> { ::Elevenlabs::Types::ServiceLocationType }, optional: true, nullable: false
          # Optional extras that can be added to a booking of this service.
          field :add_ons, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionAddOn] }, optional: true, nullable: false
          # Capacity for `kind='group'`: how many seats a single session can sell across all registrations. Must be null for classic and rental services (those are always exclusive to one client per booking).
          field :max_participants, -> { Integer }, optional: true, nullable: true
          # Not used to limit bookings; set `max_participants` on group services instead.
          field :capacity, -> { Integer }, optional: true, nullable: true
          # Whether the service is offered; inactive services can't be booked.
          field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Whether any staff member can deliver the service. When false, only the staff in `staff_ids` can. Ignored for rentals.
          field :any_staff_member, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Staff assigned to this service; must be empty for kind='rental'.
          field :staff_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
          # Assets, such as rooms or equipment, this service can be booked on.
          field :asset_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
          # How far into the future customer-facing channels (public booking page, voice agent) may book this service. Applies to every kind.
          field :advance_booking_minutes, -> { Integer }, optional: true, nullable: false
          # Locations where this service is offered; empty list means all locations.
          field :location_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
          # Whether the service is listed on the public booking page.
          field :display_on_booking_page, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Travel time in minutes added before/after appointments for customer-location services. Blocks the staff member's calendar but is not visible to the customer. Ignored when `service_location='business'`.
          field :travel_minutes, -> { Integer }, optional: true, nullable: false
          # Add travel time before the appointment (outbound trip).
          field :travel_before, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Add travel time after the appointment (return trip).
          field :travel_after, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Time-bound discounts applicable to this service or specific variants.
          field :promotions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionServicePromotion] }, optional: true, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_array!(intake_questions, 'intake_questions', max_items: 10)
            ::Elevenlabs::Validator.validate_array!(groups, 'groups', max_items: 20)
            ::Elevenlabs::Validator.validate_integer!(ungrouped_rank, 'ungrouped_rank', min: 0)
            ::Elevenlabs::Validator.validate_array!(variants, 'variants', min_items: 1, max_items: 20)
            ::Elevenlabs::Validator.validate_integer!(buffer_minutes, 'buffer_minutes', min: 0, max: 1440)
            ::Elevenlabs::Validator.validate_array!(add_ons, 'add_ons', max_items: 10)
            ::Elevenlabs::Validator.validate_integer!(max_participants, 'max_participants', min: 2, max: 200)
            ::Elevenlabs::Validator.validate_integer!(advance_booking_minutes, 'advance_booking_minutes', min: 0, max: 525_600)
            ::Elevenlabs::Validator.validate_integer!(travel_minutes, 'travel_minutes', min: 0, max: 480)
            ::Elevenlabs::Validator.validate_array!(promotions, 'promotions', max_items: 10)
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

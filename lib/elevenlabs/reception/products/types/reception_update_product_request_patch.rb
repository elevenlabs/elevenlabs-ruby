# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Products
      module Types
        class ReceptionUpdateProductRequestPatch < ::Elevenlabs::Internal::Types::Model
          # ID of the product. Returned when you create one; list them with `GET /v1/reception/products`.
          field :product_id, -> { String }, optional: false, nullable: false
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
          field :name, -> { String }, optional: true, nullable: false
          field :description, -> { String }, optional: true, nullable: false
          # Price of the product; null for no listed price.
          field :price, -> { Float }, optional: true, nullable: true
          # False hides the product without deleting it.
          field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # False keeps the product listed (callers can ask about it) but not orderable.
          field :orderable, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Fulfillment options customers may choose when ordering this product.
          field :allowed_fulfillment_types, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::OrderFulfillmentType] }, optional: true, nullable: false
          # Locations where this product is sold; empty list means all locations.
          field :location_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
          # Whether this product is counted. Switching it only changes the mode: turning it on keeps whatever is already on hand, turning it off drops the counts. Use the stock endpoints to change the amounts themselves.
          field :track_quantity, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

          def validate!
            Validator.validate_number!(price, 'price', min: 0)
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

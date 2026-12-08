# frozen_string_literal: true

module Elevenlabs
  module Types
    # Represents a product, menu item, or catalog item.
    #
    # Used for restaurants (menu), e-commerce (products), salons (retail items), etc.
    class ReceptionProduct < ::Elevenlabs::Internal::Types::Model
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
      # On-hand quantity by location. None means unlimited. A missing location key means zero.
      field :stock, -> { ::Elevenlabs::Internal::Types::Hash[String, Integer] }, optional: true, nullable: true
      # The product's ID.
      field :id, -> { String }, optional: false, nullable: false
      # Unix timestamp (seconds since epoch)
      field :created_at_unix, -> { Integer }, optional: true, nullable: false
      # Unix timestamp (seconds since epoch)
      field :updated_at_unix, -> { Integer }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(intake_questions, 'intake_questions', max_items: 10)
        ::Elevenlabs::Validator.validate_array!(groups, 'groups', max_items: 20)
        ::Elevenlabs::Validator.validate_integer!(ungrouped_rank, 'ungrouped_rank', min: 0)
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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # A time-bound promotion on a service/variant or on add-ons.
    class ReceptionServicePromotion < ::Elevenlabs::Internal::Types::Model
      # Stable ID of this promotion.
      field :id, -> { String }, optional: true, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      # What a promotion discounts: the service price or add-on prices.
      field :target, -> { ::Elevenlabs::Types::PromotionTarget }, optional: true, nullable: false
      # When set (target=service), the promotion applies only to this variant.
      field :variant_id, -> { String }, optional: true, nullable: true
      # When set (target=add_on), the promotion applies only to this add-on.
      field :add_on_id, -> { String }, optional: true, nullable: true
      # The final price when this promotion is applied to a matching line item.
      field :promotional_price, -> { Float }, optional: false, nullable: false
      # Days when the promotion is active (0=Monday, 6=Sunday); empty means every day.
      field :days_of_week, -> { ::Elevenlabs::Internal::Types::Array[Integer] }, optional: true, nullable: false
      # First day the promotion applies, inclusive.
      field :start_date, -> { String }, optional: false, nullable: false
      # Last day the promotion applies, inclusive; on or after `start_date`.
      field :end_date, -> { String }, optional: false, nullable: false
      # Whether the promotion applies; inactive promotions are ignored.
      field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        Validator.validate_number!(promotional_price, 'promotional_price', min: 0)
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

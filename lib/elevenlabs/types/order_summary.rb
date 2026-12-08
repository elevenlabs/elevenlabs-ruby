# frozen_string_literal: true

module Elevenlabs
  module Types
    class OrderSummary < ::Elevenlabs::Internal::Types::Model
      field :order_id, -> { String }, optional: false, nullable: false
      # The display name of the order.
      field :name, -> { String }, optional: false, nullable: false
      field :state, -> { ::Elevenlabs::Types::OrderState }, optional: false, nullable: false
      # The total price for all items in USD. Excluded from response until quotes are available.
      field :total_amount_usd, -> { Float }, optional: true, nullable: true
      # Whether this is a sandbox order that auto-progresses without producer intervention.
      field :sandbox, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The timestamp when the order was submitted, if applicable.
      field :submitted_at, -> { String }, optional: true, nullable: true
      # The timestamp when the order was last modified, if applicable.
      field :updated_at, -> { String }, optional: true, nullable: true
      # The reason the order was cancelled, if applicable.
      field :cancel_reason, -> { String }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(order_id, 'order_id', pattern: /^prodorder_[a-z0-9]{26}$/)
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

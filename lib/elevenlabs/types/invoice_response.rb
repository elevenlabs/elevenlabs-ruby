# frozen_string_literal: true

module Elevenlabs
  module Types
    class InvoiceResponse < ::Elevenlabs::Internal::Types::Model
      # The amount due in cents.
      field :amount_due_cents, -> { Integer }, optional: false, nullable: false
      # The subtotal amount in cents before tax (exclusive of tax and discounts).
      field :subtotal_cents, -> { Integer }, optional: true, nullable: true
      # The tax amount in cents.
      field :tax_cents, -> { Integer }, optional: true, nullable: true
      # Deprecated. Use [discounts] instead. The discount applied to the invoice. E.g. [20.0f] for 20% off.
      field :discount_percent_off, -> { Float }, optional: true, nullable: true
      # Deprecated. Use [discounts] instead. The discount applied to the invoice. E.g. [20.0f] for 20 cents off.
      field :discount_amount_off, -> { Float }, optional: true, nullable: true
      # The discounts applied to the invoice.
      field :discounts, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DiscountResponseModel] }, optional: false, nullable: false
      # The Unix timestamp of the next payment attempt. -1 when there is no next payment attempt.
      field :next_payment_attempt_unix, -> { Integer }, optional: false, nullable: false
      # Deprecated. Use [payment_intent_statusses] instead. The status of this invoice's first payment intent. None when there is no payment intent.
      field :payment_intent_status, -> { ::Elevenlabs::Types::InvoiceResponsePaymentIntentStatus }, optional: false, nullable: true
      # The statuses of this invoice's payment intents. Empty list when there are no payment intents.
      field :payment_intent_statusses, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::InvoiceResponsePaymentIntentStatussesItem] }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerInvoiceDetail < ::Elevenlabs::Internal::Types::Model
      field :invoice_id, -> { String }, optional: false, nullable: false
      # The workspace this charge paid for.
      field :workspace_id, -> { String }, optional: false, nullable: true
      field :workspace_name, -> { String }, optional: false, nullable: false
      # `open` while the card is still being retried; `void` once retries ran out and the workspace's plan was ended.
      field :status, -> { ::Elevenlabs::Types::ResellerInvoiceStatus }, optional: false, nullable: false
      # Invoice total, in the currency's minor unit.
      field :amount_cents, -> { Integer }, optional: false, nullable: false
      field :currency, -> { String }, optional: false, nullable: false
      field :created_unix, -> { Integer }, optional: false, nullable: false
      field :paid_unix, -> { Integer }, optional: true, nullable: true
      # Stripe's hosted payment page, only while open.
      field :pay_url, -> { String }, optional: true, nullable: true
      field :pdf_url, -> { String }, optional: true, nullable: true
      field :lines, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerInvoiceLine] }, optional: false, nullable: false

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

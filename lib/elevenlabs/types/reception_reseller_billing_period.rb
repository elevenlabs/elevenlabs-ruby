# frozen_string_literal: true

module Elevenlabs
  module Types
    class ReceptionResellerBillingPeriod < ::Elevenlabs::Internal::Types::Model
      field :billing_cycle_id, -> { String }, optional: false, nullable: false
      # An annual term has one period per monthly allowance.
      field :billing_period, -> { ::Elevenlabs::Types::BillingPeriod }, optional: false, nullable: false
      field :start_unix, -> { Integer }, optional: false, nullable: false
      # When the period closed; earlier than scheduled after a tier change.
      field :end_unix, -> { Integer }, optional: false, nullable: false
      # Why a period ended. Stripe values map from ``invoice.billing_reason``.
      field :closed_by, -> { ::Elevenlabs::Types::ReceptionGrantReason }, optional: false, nullable: false
      field :tier, -> { ::Elevenlabs::Types::ResellerPeriodTier }, optional: false, nullable: false
      field :counters, -> { ::Elevenlabs::Types::ResellerPeriodCounters }, optional: false, nullable: false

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

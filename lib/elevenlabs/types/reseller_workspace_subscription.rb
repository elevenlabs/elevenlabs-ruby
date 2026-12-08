# frozen_string_literal: true

module Elevenlabs
  module Types
    # A reseller-managed paid subscription, as the reseller can act on it.
    #
    # Present only for a workspace the reseller actually sells to: untiered and
    # trial workspaces have no subscription to change or end, and are assigned to
    # instead.
    class ResellerWorkspaceSubscription < ::Elevenlabs::Internal::Types::Model
      field :tier_id, -> { String }, optional: false, nullable: false
      # Price frozen at grant for the current billing cadence, not the live catalog price.
      field :subscription_price_usd, -> { Float }, optional: true, nullable: true
      # Cadence being billed. None only for a subscription mid-provisioning.
      field :billing_period, -> { ::Elevenlabs::Types::ResellerWorkspaceSubscriptionBillingPeriod }, optional: false, nullable: true
      # When the current period ends, and so when a deferred change lands.
      field :billing_period_end_unix, -> { Integer }, optional: false, nullable: false
      # When the subscription ends. Set means a pending unassignment the reseller can still undo.
      field :cancel_at_unix, -> { Integer }, optional: true, nullable: true
      # Tier this workspace drops to at the period boundary, if a downgrade is already scheduled.
      field :pending_downgrade_tier, -> { String }, optional: true, nullable: true
      # When that scheduled downgrade takes effect.
      field :pending_downgrade_at_unix, -> { Integer }, optional: true, nullable: true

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

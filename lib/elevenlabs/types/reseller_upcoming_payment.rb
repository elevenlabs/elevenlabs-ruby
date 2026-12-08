# frozen_string_literal: true

module Elevenlabs
  module Types
    # A workspace's next renewal, estimated before its invoice is created.
    class ResellerUpcomingPayment < ::Elevenlabs::Internal::Types::Model
      field :workspace_id, -> { String }, optional: false, nullable: false
      field :workspace_name, -> { String }, optional: false, nullable: false
      # A reseller-managed paid subscription, as the reseller can act on it.
      #
      # Present only for a workspace the reseller actually sells to: untiered and
      # trial workspaces have no subscription to change or end, and are assigned to
      # instead.
      field :subscription, -> { ::Elevenlabs::Types::ResellerWorkspaceSubscription }, optional: false, nullable: false
      # The plan the renewal charges upfront: the pending downgrade's tier when there is one.
      field :plan_usd, -> { Float }, optional: false, nullable: false
      # This period's usage beyond its included minutes so far, charged at the renewal and still growing.
      field :overage_so_far_usd, -> { Float }, optional: false, nullable: false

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

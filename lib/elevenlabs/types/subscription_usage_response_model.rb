# frozen_string_literal: true

module Elevenlabs
  module Types
    class SubscriptionUsageResponseModel < ::Elevenlabs::Internal::Types::Model
      # The rollover credits quota.
      field :rollover_credits_quota, -> { Integer }, optional: false, nullable: false
      # The subscription cycle credits quota.
      field :subscription_cycle_credits_quota, -> { Integer }, optional: false, nullable: false
      # The manually gifted credits quota.
      field :manually_gifted_credits_quota, -> { Integer }, optional: false, nullable: false
      # The payg credits quota.
      field :payg_credits_quota, -> { Integer }, optional: true, nullable: true
      # The rollover credits used.
      field :rollover_credits_used, -> { Integer }, optional: false, nullable: false
      # The subscription cycle credits used.
      field :subscription_cycle_credits_used, -> { Integer }, optional: false, nullable: false
      # The manually gifted credits used.
      field :manually_gifted_credits_used, -> { Integer }, optional: false, nullable: false
      # The payg credits used.
      field :payg_credits_used, -> { Integer }, optional: true, nullable: true
      # The paid usage based credits used.
      field :paid_usage_based_credits_used, -> { Integer }, optional: false, nullable: false
      # The actual reported credits.
      field :actual_reported_credits, -> { Integer }, optional: false, nullable: false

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

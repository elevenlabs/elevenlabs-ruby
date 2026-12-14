# frozen_string_literal: true

module Elevenlabs
  module Types
    module ReceptionGrantReason
      extend ::Elevenlabs::Internal::Types::Enum

      NEW_SUBSCRIPTION = :new_subscription
      RENEWAL = :renewal
      TIER_CHANGE = :tier_change
      ANNUAL_REFRESH = :annual_refresh
      TRIAL = :trial
      ADMIN = :admin
      SUBSCRIPTION_ENDED = :subscription_ended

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

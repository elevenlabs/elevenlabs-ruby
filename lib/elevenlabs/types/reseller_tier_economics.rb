# frozen_string_literal: true

module Elevenlabs
  module Types
    # A tier's prices and the limits shown on its tier card.
    class ResellerTierEconomics < ::Elevenlabs::Internal::Types::Model
      # What one month is sold for.
      field :monthly_price_usd, -> { Float }, optional: false, nullable: false
      # What a year up front is sold for. Null for the trial.
      field :annual_price_usd, -> { Float }, optional: false, nullable: true
      # Phone minutes included each month. A web minute draws half a minute, a chat message a tenth.
      field :included_minutes_per_month, -> { Float }, optional: false, nullable: false
      # Charged per minute past the included ones. Null for the trial.
      field :overage_price_per_minute_usd, -> { Float }, optional: false, nullable: true
      # Phone numbers a workspace on this tier can hold at once.
      field :max_phone_numbers, -> { Integer }, optional: false, nullable: false
      # Calls a workspace on this tier can take at the same time.
      field :concurrent_calls, -> { Integer }, optional: false, nullable: false
      # Business locations a workspace on this tier can have active.
      field :max_active_locations, -> { Integer }, optional: false, nullable: false
      # Receptionists a workspace on this tier can have active.
      field :max_customer_facing_agents, -> { Integer }, optional: false, nullable: false
      # Team members a workspace on this tier can have, counting pending invites.
      field :max_team_members, -> { Integer }, optional: false, nullable: false
      # Messages the owner can send the Assistant each day.
      field :assistant_daily_messages, -> { Integer }, optional: false, nullable: false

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

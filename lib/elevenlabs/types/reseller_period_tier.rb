# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerPeriodTier < ::Elevenlabs::Internal::Types::Model
      field :tier_id, -> { String }, optional: false, nullable: false
      field :tier_name, -> { String }, optional: false, nullable: false
      # Credits the shared pool granted, rollover included; null on a per-channel tier.
      field :credits, -> { Float }, optional: false, nullable: true
      # Allowances per channel; empty on a shared-pool tier.
      field :channel_pools, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerChannelPoolAllowance] }, optional: false, nullable: false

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

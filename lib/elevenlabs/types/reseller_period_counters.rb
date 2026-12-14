# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerPeriodCounters < ::Elevenlabs::Internal::Types::Model
      # Null on a per-channel tier.
      field :credits_used, -> { Float }, optional: false, nullable: true
      # Credits past the allowance billed as overage; null on a per-channel tier.
      field :overage_credits, -> { Float }, optional: false, nullable: true
      field :channel_pools, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerChannelPoolCounter] }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class TransferRuleOutput < ::Elevenlabs::Internal::Types::Model
      # At most one transfer configuration per telephony provider. A provider without an entry cannot use this transfer rule.
      field :provider_configs, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TransferRuleOutputProviderConfigsItem] }, optional: false, nullable: false
      # When the agent should pick this transfer. Supports dynamic variables.
      field :condition, -> { String }, optional: false, nullable: false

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

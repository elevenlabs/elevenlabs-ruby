# frozen_string_literal: true

module Elevenlabs
  module Types
    class TransferToNumberToolConfigOutput < ::Elevenlabs::Internal::Types::Model
      field :system_tool_type, -> { ::Elevenlabs::Types::TransferToNumberToolConfigOutputSystemToolType }, optional: true, nullable: false
      field :transfers, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::PhoneNumberTransfer] }, optional: false, nullable: false
      # Per-provider transfer configuration. Mutually exclusive with `transfers`: a tool sets exactly one of the two. When present, the configuration matching the call's telephony provider is offered to the agent and executed.
      field :transfer_rules, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TransferRuleOutput] }, optional: true, nullable: false
      # Whether to play a message to the client while they wait for transfer. Defaults to true for backward compatibility.
      field :enable_client_message, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

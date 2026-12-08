# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Receptionists
      module TransferRules
        module Types
          # Request model for updating an existing transfer rule.
          class ReceptionUpdateTransferRuleRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the receptionist. List them with `GET /v1/reception/customer-facing-agents`.
            field :agent_id, -> { String }, optional: false, nullable: false
            # ID of the transfer rule. Returned when you add one, and listed in the receptionist's `config.transfer_rules`.
            field :rule_id, -> { String }, optional: false, nullable: false
            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
            field :label, -> { String }, optional: false, nullable: false
            field :phone_number, -> { String }, optional: false, nullable: false
            field :condition, -> { String }, optional: false, nullable: false
            # DTMF digits automatically played after the transfer destination picks up (e.g. '1' to answer a 'press 1 to accept' screen, or 'www1234' to key an extension after a pause). Valid characters are 0-9, *, #, w (0.5s pause) and W (1s pause). Twilio transfers only.
            field :post_dial_digits, -> { String }, optional: true, nullable: true

            def validate!
              ::Elevenlabs::Validator.validate_string!(post_dial_digits, 'post_dial_digits', min_length: 1, max_length: 50, pattern: /^[0-9*#wW]*$/)
            end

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
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Receptionists
      module TransferRules
        module Types
          class DeleteTransferRulesRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the receptionist. List them with `GET /v1/reception/customer-facing-agents`.
            field :agent_id, -> { String }, optional: false, nullable: false

            # ID of the transfer rule. Returned when you add one, and listed in the receptionist's `config.transfer_rules`.
            field :rule_id, -> { String }, optional: false, nullable: false

            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          end
        end
      end
    end
  end
end

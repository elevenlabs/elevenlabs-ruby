# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Receptionists
      module Procedures
        module Types
          class DeleteProceduresRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the receptionist. List them with `GET /v1/reception/customer-facing-agents`.
            field :agent_id, -> { String }, optional: false, nullable: false

            # ID of the procedure. Returned when you add one; list them with `GET /v1/reception/customer-facing-agents/{agent_id}/procedures`.
            field :procedure_id, -> { String }, optional: false, nullable: false

            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          end
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Receptionists
      module Procedures
        module Types
          # Request model for updating an existing procedure.
          class ReceptionUpdateProcedureRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the receptionist. List them with `GET /v1/reception/customer-facing-agents`.
            field :agent_id, -> { String }, optional: false, nullable: false
            # ID of the procedure. Returned when you add one; list them with `GET /v1/reception/customer-facing-agents/{agent_id}/procedures`.
            field :procedure_id, -> { String }, optional: false, nullable: false
            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
            field :name, -> { String }, optional: false, nullable: false
            field :trigger, -> { String }, optional: false, nullable: false
            # Step-by-step instructions, as markdown.
            field :body, -> { String }, optional: true, nullable: false

            def validate!
              ::Elevenlabs::Validator.validate_string!(body, 'body', max_length: 40_000)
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

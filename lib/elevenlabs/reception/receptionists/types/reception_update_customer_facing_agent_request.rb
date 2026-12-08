# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Receptionists
      module Types
        class ReceptionUpdateCustomerFacingAgentRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the receptionist. List them with `GET /v1/reception/customer-facing-agents`.
          field :agent_id, -> { String }, optional: false, nullable: false
          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          # Receptionist settings to change; omitted settings keep their value.
          field :config, -> { ::Elevenlabs::Types::ReceptionCustomerFacingConfigPatch }, optional: true, nullable: true
          # New display name for the receptionist.
          field :name, -> { String }, optional: true, nullable: true
          # New website widget appearance.
          field :widget, -> { ::Elevenlabs::Types::ReceptionWidgetAppearance }, optional: true, nullable: false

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

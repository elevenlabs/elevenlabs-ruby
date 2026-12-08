# frozen_string_literal: true

module Elevenlabs
  module Reception
    module PhoneNumbers
      module Types
        # Body for attaching a phone number to a different receptionist.
        class ReassignPhoneRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the phone number assignment. Returned when you assign a number; list them with `GET /v1/reception/phone-numbers/assignments`.
          field :phone_assignment_id, -> { String }, optional: false, nullable: false
          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          # The receptionist that answers calls to the number from now on.
          field :customer_facing_agent_id, -> { String }, optional: false, nullable: false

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

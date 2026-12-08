# frozen_string_literal: true

module Elevenlabs
  module Reception
    module PhoneNumbers
      module Types
        # Body for giving a receptionist a phone number.
        class CreatePhoneAssignmentRequest < ::Elevenlabs::Internal::Types::Model
          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          # The receptionist that answers calls to the number.
          field :customer_facing_agent_id, -> { String }, optional: false, nullable: false
          # Preferred area codes, e.g. `["415", "628"]`. In the US and Canada, codes outside the business's country are ignored, and any number is given when none of these is available. For a local number in a country that requires paperwork, give the code as dialed in that country, e.g. `["020"]` for London, and only a number in one of the first five of these areas is issued. Ignored where a local number has to be in the business address's own area, or where numbers have no area.
          field :area_codes, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
          # Local or mobile, in a country that requires paperwork before a number takes calls. Leave unset to try mobile first. Ignored in the US and Canada.
          field :number_type, -> { ::Elevenlabs::Types::ApplicationNumberType }, optional: true, nullable: false
          # Client-generated key that makes a retry safe. The same key and body within 24 hours returns the first result without running again. While that first request is still running, a retry gets 409 `idempotency_key_in_progress`; a different body with the same key gets 400 `idempotency_key_reused`. A request that fails is not saved, so it can be retried with the same key.
          field :idempotency_key, -> { String }, optional: true, nullable: true

          def validate!
            ::Elevenlabs::Validator.validate_string!(idempotency_key, 'idempotency_key', max_length: 255)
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

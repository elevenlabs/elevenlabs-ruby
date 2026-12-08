# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Subscriptions
      module Types
        # Put a workspace with no subscription onto one of the reseller's tiers.
        class AssignResellerTierRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
          field :workspace_id, -> { String }, optional: false, nullable: false
          field :tier_id, -> { String }, optional: false, nullable: false
          field :billing_period, -> { ::Elevenlabs::Reception::Subscriptions::Types::AssignResellerTierRequestBillingPeriod }, optional: true, nullable: false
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

# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Workspaces
      module Types
        class ReceptionProvisionResellerWorkspaceRequest < ::Elevenlabs::Internal::Types::Model
          field :business_name, -> { String }, optional: false, nullable: false
          # The business's vertical, used with `complete_onboarding`. Without it, onboarding picks the vertical as usual.
          field :vertical, -> { ::Elevenlabs::Types::ReceptionVertical }, optional: true, nullable: true
          # The country the business starts in, as a two-letter ISO 3166-1 code (`GB` for the United Kingdom, not `UK`). For a country Reception has a language for, the receptionist starts in its most common one unless `language` is given, and the business's own prices use the country's currency. A `phone_number` has to be from this country. The owner can change it in sign-up.
          field :business_country, -> { String }, optional: true, nullable: true
          # The language the receptionist starts in, as one of Reception's language codes, such as `fr`, or `pt-br` for Brazilian Portuguese; not a locale like `fr-CA` or a name like `French`. Needs `business_country`. A language set by your default template takes precedence.
          field :language, -> { String }, optional: true, nullable: true
          # The template the receptionist starts from, used with `complete_onboarding`. It must be one businesses can choose, for the business's vertical or `other`. Without it, the receptionist starts from your default for the vertical.
          field :template_id, -> { String }, optional: true, nullable: true
          # Bill the workspace's own customer instead of the reseller: it checks out and sees its billing itself, and the reseller earns a commission. Only for a reseller on standard billing.
          field :charge_customer, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Paid tier to subscribe to. Omitted leaves the workspace with no subscription.
          field :subscription, -> { ::Elevenlabs::Types::ProvisionResellerWorkspaceSubscription }, optional: true, nullable: true
          # A free number from the reseller's phone pool, reserved for the workspace until onboarding binds it to the receptionist.
          field :phone_number, -> { String }, optional: true, nullable: true
          # People to invite once the workspace exists, capped by the tier's team size. Best-effort: each outcome is in `member_results`.
          field :members, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TeamInviteRequest] }, optional: true, nullable: false
          # Finish setup right away, as `POST /v1/reception/reseller/workspaces/{workspace_id}/complete-onboarding` does. Best-effort: `onboarding_completed_at_unix` stays null on failure, and that call can be retried.
          field :complete_onboarding, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # Your own key-value pairs for the workspace, such as your customer or contract id. Up to 20 keys of up to 40 characters, without `.` or `$`, and values of up to 500 characters. Not shown to the workspace's members.
          field :metadata, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
          # Client-generated key that makes a retry safe. The same key and body within 24 hours returns the first result without running again. While that first request is still running, a retry gets 409 `idempotency_key_in_progress`; a different body with the same key gets 400 `idempotency_key_reused`. A request that fails is not saved, so it can be retried with the same key.
          field :idempotency_key, -> { String }, optional: true, nullable: true

          def validate!
            ::Elevenlabs::Validator.validate_string!(business_name, 'business_name', min_length: 1, max_length: 100)
            ::Elevenlabs::Validator.validate_string!(template_id, 'template_id', max_length: 100)
            ::Elevenlabs::Validator.validate_array!(members, 'members', max_items: 100)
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

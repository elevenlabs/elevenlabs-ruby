# frozen_string_literal: true

module Elevenlabs
  module Types
    class ProvisionResellerWorkspaceResponse < ::Elevenlabs::Internal::Types::Model
      field :workspace_id, -> { String }, optional: false, nullable: false
      field :business_name, -> { String }, optional: false, nullable: false
      field :billing_tier, -> { String }, optional: false, nullable: true
      field :receptionist_count, -> { Integer }, optional: false, nullable: false
      field :calls_last30days, -> { Integer }, optional: false, nullable: false, api_name: 'calls_last_30_days'
      field :created_at_unix, -> { Integer }, optional: false, nullable: false
      # The reseller-managed subscription, when this workspace has one. None means the reseller sells nothing here: no tier is assigned yet, or the workspace pays for its own subscription (see charge_customer).
      field :subscription, -> { ::Elevenlabs::Types::ResellerWorkspaceSubscription }, optional: true, nullable: false
      # The workspace pays for its own subscription, so its tier can't be assigned or changed here.
      field :charge_customer, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether this workspace can be soft-deleted. Standard billing requires it to have no paid plan or ongoing Stripe subscription.
      field :can_delete, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # A charge for this workspace is unpaid. Assigning or changing a tier is refused until it clears, so surface it rather than letting it fail.
      field :has_payment_issue, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The customer's main contact: the email of the workspace's earliest admin that is a person. None until someone invited as admin joins.
      field :owner_email, -> { String }, optional: true, nullable: true
      # When onboarding finished. Until then the onboarding wizard may replace or remove the workspace's business data.
      field :onboarding_completed_at_unix, -> { Integer }, optional: true, nullable: true
      # Your own key-value pairs for the workspace.
      field :metadata, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      field :member_results, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TeamInviteResult] }, optional: true, nullable: false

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

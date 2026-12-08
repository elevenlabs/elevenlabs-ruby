# frozen_string_literal: true

module Elevenlabs
  module Types
    class Subscription < ::Elevenlabs::Internal::Types::Model
      # The tier of the user's subscription.
      field :tier, -> { String }, optional: false, nullable: false
      # The number of characters used by the user.
      field :character_count, -> { Integer }, optional: false, nullable: false
      # The maximum number of characters allowed in the current billing period.
      field :character_limit, -> { Integer }, optional: false, nullable: false
      # Deprecated: use `max_credit_limit_extension`. Maximum number of characters that the character limit can be exceeded by. Managed by the workspace admin.
      field :max_character_limit_extension, -> { Integer }, optional: false, nullable: true
      # Maximum number of credits that the credit limit can be exceeded by. Managed by the workspace admin. `"unlimited"` means no cap, `0` means usage-based billing is disabled.
      field :max_credit_limit_extension, -> { ::Elevenlabs::Types::SubscriptionMaxCreditLimitExtension }, optional: false, nullable: false
      # Whether the workspace is entitled to enter overages (usage-based billing).
      field :can_extend_character_limit, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Deprecated: use `max_credit_limit_extension != 0`. Whether the user is allowed to extend their character limit.
      field :allowed_to_extend_character_limit, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The Unix timestamp of the next character count reset.
      field :next_character_count_reset_unix, -> { Integer }, optional: true, nullable: true
      # The number of voice slots used by the user.
      field :voice_slots_used, -> { Integer }, optional: false, nullable: false
      # The number of professional voice slots used. For consolidated billing this is the group-wide count across all workspaces in the group; see professional_voice_slots_used_in_workspace for the current workspace only.
      field :professional_voice_slots_used, -> { Integer }, optional: false, nullable: false
      # The number of professional voice slots used in the current workspace. For consolidated billing, professional_voice_slots_used counts across all workspaces in the group, while this counts only the current workspace.
      field :professional_voice_slots_used_in_workspace, -> { Integer }, optional: false, nullable: false
      # The maximum number of voice slots allowed for the user.
      field :voice_limit, -> { Integer }, optional: false, nullable: false
      # The maximum number of voice add/edits allowed for the user.
      field :max_voice_add_edits, -> { Integer }, optional: true, nullable: true
      # The number of voice add/edits used by the user.
      field :voice_add_edit_counter, -> { Integer }, optional: false, nullable: false
      # The maximum number of professional voices allowed for the user.
      field :professional_voice_limit, -> { Integer }, optional: false, nullable: false
      # Whether the user can extend their voice limit.
      field :can_extend_voice_limit, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the user can use instant voice cloning.
      field :can_use_instant_voice_cloning, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the user can use professional voice cloning.
      field :can_use_professional_voice_cloning, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The currency of the user's subscription.
      field :currency, -> { ::Elevenlabs::Types::Currency }, optional: true, nullable: false
      # Currency/amount pair.
      field :current_overage, -> { ::Elevenlabs::Types::Price }, optional: false, nullable: false
      field :status, -> { ::Elevenlabs::Types::SubscriptionStatusType }, optional: false, nullable: false
      # The billing period of the user's subscription.
      field :billing_period, -> { ::Elevenlabs::Types::BillingPeriod }, optional: true, nullable: false
      # The character refresh period of the user's subscription.
      field :character_refresh_period, -> { ::Elevenlabs::Types::CharacterRefreshPeriod }, optional: true, nullable: false
      # The next invoice for the user.
      field :next_invoice, -> { ::Elevenlabs::Types::InvoiceResponse }, optional: true, nullable: true
      # The open invoices for the user.
      field :open_invoices, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::InvoiceResponse] }, optional: false, nullable: false
      # Whether the user has open invoices.
      field :has_open_invoices, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether cancelling the subscription now ends it immediately, because an unpaid invoice is being collected, rather than at the end of the billing period.
      field :cancels_immediately, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The pending change for the user.
      field :pending_change, -> { ::Elevenlabs::Types::SubscriptionPendingChange }, optional: true, nullable: true
      # True if any workspace owned by this user's auth account has redeemed the starter first-month discount coupon.
      field :has_used_starter_coupon_on_account, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # True if any workspace owned by this user's auth account has redeemed the creator first-month discount coupon.
      field :has_used_creator_coupon_on_account, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # True if this user's auth account qualifies for the Starter first-month promo, using the same check as checkout. The starter_discount feature flag still decides whether the promo is offered.
      field :is_eligible_for_starter_promo, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

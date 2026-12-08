# frozen_string_literal: true

module Elevenlabs
  module Types
    # Unified container for all platform limits.
    #
    # Can be used by:
    # - Billing groups (WorkspaceGroupDBModel.platform_limits)
    # - Child workspaces (SubscriptionDBModel.platform_limits)
    # - API keys (XiApiKeyMetadataDBModel.platform_limits)
    #
    # All fields are required when platform_limits exists. Use limit=None for unlimited.
    class PlatformLimits < ::Elevenlabs::Internal::Types::Model
      # Platform limit with usage stored in Firestore. Example: credit usage tracked in Firestore.
      field :credits, -> { ::Elevenlabs::Types::StoredUsagePlatformLimit }, optional: true, nullable: false
      # Platform limit with usage computed externally. Example: PVCs use the count_owned_pro_voices_in_billing_group function to compute the usage.
      field :pvc, -> { ::Elevenlabs::Types::ComputedUsagePlatformLimit }, optional: true, nullable: false
      # Platform limit with usage computed externally. Example: PVCs use the count_owned_pro_voices_in_billing_group function to compute the usage.
      field :concurrency, -> { ::Elevenlabs::Types::ComputedUsagePlatformLimit }, optional: true, nullable: false
      # Platform limit with usage computed externally. Example: PVCs use the count_owned_pro_voices_in_billing_group function to compute the usage.
      field :dubbing_concurrency, -> { ::Elevenlabs::Types::ComputedUsagePlatformLimit }, optional: true, nullable: false
      # Platform limit with usage computed externally. Example: PVCs use the count_owned_pro_voices_in_billing_group function to compute the usage.
      field :music_concurrency, -> { ::Elevenlabs::Types::ComputedUsagePlatformLimit }, optional: true, nullable: false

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

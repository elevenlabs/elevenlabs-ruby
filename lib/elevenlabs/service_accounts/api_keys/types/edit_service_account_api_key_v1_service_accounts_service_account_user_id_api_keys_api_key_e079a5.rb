# frozen_string_literal: true

module Elevenlabs
  module ServiceAccounts
    module APIKeys
      module Types
        class BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatch < ::Elevenlabs::Internal::Types::Model
          field :service_account_user_id, -> { String }, optional: false, nullable: false
          field :api_key_id, -> { String }, optional: false, nullable: false
          # Whether to enable or disable the API key.
          field :is_enabled, -> { ::Elevenlabs::ServiceAccounts::APIKeys::Types::BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatchIsEnabled }, optional: true, nullable: false
          # The name of the XI API key to use (used for identification purposes only).
          field :name, -> { String }, optional: true, nullable: true
          # The permissions of the XI API.
          field :permissions, -> { ::Elevenlabs::ServiceAccounts::APIKeys::Types::BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatchPermissions }, optional: true, nullable: false
          # The character limit of the XI API key. If provided this will limit the usage of this api key to n characters per month where n is the chosen value. Requests that incur charges will fail after reaching this monthly limit.
          field :character_limit, -> { ::Elevenlabs::ServiceAccounts::APIKeys::Types::BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatchCharacterLimit }, optional: true, nullable: true
          # List of IP addresses or CIDR ranges allowed to use this API key. Each entry may be a CIDR range (e.g. '10.0.0.0/24') or a bare IP address (normalized to /32 or /128). On create, omit or pass null to allow all IPs. On update, omit to leave the allowlist unchanged, or pass "clear" to remove it.
          field :allowed_ips, -> { ::Elevenlabs::ServiceAccounts::APIKeys::Types::BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatchAllowedIps }, optional: true, nullable: false
          # Whether the holder of this key may disable it via the self-disable endpoint. On create, omit or pass null to use the workspace's default (enabled for non-Enterprise plans, disabled for Enterprise plans). On update, omit to leave it unchanged, or pass "clear" to reset it to the workspace default. Only honored for workspaces with self-disable access enabled.
          field :third_party_disable_allowed, -> { ::Elevenlabs::ServiceAccounts::APIKeys::Types::BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatchThirdPartyDisableAllowed }, optional: true, nullable: false
          # Maximum concurrent text-to-speech/speech-to-speech requests for this API key. Only available for enterprise customers.
          field :tts_concurrency_limit, -> { ::Elevenlabs::ServiceAccounts::APIKeys::Types::BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatchTtsConcurrencyLimit }, optional: true, nullable: true
          # Maximum concurrent dubbing requests for this API key. Only available for enterprise customers.
          field :dubbing_concurrency_limit, -> { ::Elevenlabs::ServiceAccounts::APIKeys::Types::BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatchDubbingConcurrencyLimit }, optional: true, nullable: true
          # Maximum concurrent music generation requests for this API key. Only available for enterprise customers.
          field :music_concurrency_limit, -> { ::Elevenlabs::ServiceAccounts::APIKeys::Types::BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatchMusicConcurrencyLimit }, optional: true, nullable: true
          # Unix timestamp (in seconds) after which this API key stops working. When set, it must be at least 15 minutes and at most 90 days in the future. On create, omit or pass null for a key that never expires. On update, omit to leave it unchanged, or pass "clear" to remove the expiry (never expires). A workspace may disallow never-expiring keys, or allow them only on service account API keys; creating one or clearing an expiry then fails.
          field :expires_at_unix, -> { ::Elevenlabs::ServiceAccounts::APIKeys::Types::BodyEditServiceAccountApiKeyV1ServiceAccountsServiceAccountUserIdApiKeysApiKeyIdPatchExpiresAtUnix }, optional: true, nullable: false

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

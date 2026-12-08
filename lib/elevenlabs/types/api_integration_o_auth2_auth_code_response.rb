# frozen_string_literal: true

module Elevenlabs
  module Types
    # Response model for integration-managed OAuth2 Auth Code auth connections
    class APIIntegrationOAuth2AuthCodeResponse < ::Elevenlabs::Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false
      field :auth_type, -> { ::Elevenlabs::Types::APIIntegrationOAuth2AuthCodeResponseAuthType }, optional: true, nullable: false
      field :provider, -> { String }, optional: false, nullable: false
      field :token_url, -> { String }, optional: false, nullable: false
      field :scopes, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Separator for scopes
      field :scope_separator, -> { ::Elevenlabs::Types::APIIntegrationOAuth2AuthCodeResponseScopeSeparator }, optional: true, nullable: false
      # ISO 8601 timestamp of when the access token expires
      field :expires_at, -> { String }, optional: false, nullable: false
      field :integration_id, -> { String }, optional: false, nullable: false
      field :credential_id, -> { String }, optional: false, nullable: false
      field :id, -> { String }, optional: false, nullable: false
      field :used_by, -> { ::Elevenlabs::Types::AuthConnectionDependencies }, optional: true, nullable: false
      # Single status field shared by every auth type's stored credential.
      #
      # OAuth values (``REFRESH_FAILED``, ``REVOKED``) are written by the OAuth
      # token-manager refresh path. ``CREDENTIAL_INVALID`` is written by the
      # tool execution path when an upstream response matches a credential's
      # ``failure_signatures`` entry (Bearer, Basic auth, etc.).
      field :status, -> { ::Elevenlabs::Types::AuthConnectionStatus }, optional: true, nullable: false
      field :status_detail, -> { String }, optional: true, nullable: true
      field :status_updated_at, -> { String }, optional: true, nullable: true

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

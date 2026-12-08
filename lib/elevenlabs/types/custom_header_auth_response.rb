# frozen_string_literal: true

module Elevenlabs
  module Types
    # Response model for Custom Header Auth auth connections
    class CustomHeaderAuthResponse < ::Elevenlabs::Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false
      field :auth_type, -> { ::Elevenlabs::Types::CustomHeaderAuthResponseAuthType }, optional: true, nullable: false
      field :provider, -> { String }, optional: false, nullable: false
      # The name of the header to use for authentication (e.g., 'x-api-key')
      field :header_name, -> { String }, optional: false, nullable: false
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

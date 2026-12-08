# frozen_string_literal: true

module Elevenlabs
  module Types
    # Response model for OAuth2 JWT auth connections
    class OAuth2JwtResponse < ::Elevenlabs::Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false
      field :auth_type, -> { ::Elevenlabs::Types::OAuth2JwtResponseAuthType }, optional: true, nullable: false
      field :provider, -> { String }, optional: false, nullable: false
      # JWT signing algorithm
      field :algorithm, -> { ::Elevenlabs::Types::OAuth2JwtResponseAlgorithm }, optional: true, nullable: false
      # Key ID (kid) for JWT header - useful for key rotation
      field :key_id, -> { String }, optional: true, nullable: true
      # JWT issuer (iss claim)
      field :issuer, -> { String }, optional: false, nullable: false
      # JWT audience (aud claim)
      field :audience, -> { String }, optional: false, nullable: false
      # JWT subject (sub claim)
      field :subject, -> { String }, optional: false, nullable: false
      # Token expiration time in seconds
      field :expiration_seconds, -> { Integer }, optional: true, nullable: false
      # Additional custom claims to include in the JWT
      field :extra_params, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # Additional JWT header parameters (e.g. x5t). 'alg' and 'kid' are set from algorithm and key_id.
      field :extra_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # Token endpoint URL for exchanging JWT for access token
      field :token_url, -> { String }, optional: false, nullable: false
      # OAuth2 scopes to request when exchanging JWT for access token
      field :scopes, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Token field to extract from the token endpoint response.
      field :token_response_field, -> { ::Elevenlabs::Types::OAuth2JwtResponseTokenResponseField }, optional: true, nullable: false
      # How the JWT is used at the token endpoint. 'authorization_grant' sends it as a jwt-bearer grant. 'client_authentication' sends it as a client_assertion on a client_credentials request, with the subject as client_id and scopes in the request body.
      field :jwt_usage, -> { ::Elevenlabs::Types::OAuth2JwtResponseJwtUsage }, optional: true, nullable: false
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

      def validate!
        ::Elevenlabs::Validator.validate_integer!(expiration_seconds, 'expiration_seconds', min: 60, max: 86_400)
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

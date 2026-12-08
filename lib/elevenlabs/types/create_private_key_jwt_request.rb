# frozen_string_literal: true

module Elevenlabs
  module Types
    # Request model for creating Private Key JWT auth connections - inherits common settings and includes sensitive fields
    class CreatePrivateKeyJwtRequest < ::Elevenlabs::Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false
      field :auth_type, -> { ::Elevenlabs::Types::CreatePrivateKeyJwtRequestAuthType }, optional: true, nullable: false
      field :provider, -> { String }, optional: false, nullable: false
      # JWT signing algorithm
      field :algorithm, -> { ::Elevenlabs::Types::CreatePrivateKeyJwtRequestAlgorithm }, optional: true, nullable: false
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
      field :secret_key, -> { String }, optional: false, nullable: false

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

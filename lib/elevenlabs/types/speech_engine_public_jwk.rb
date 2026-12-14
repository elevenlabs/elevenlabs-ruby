# frozen_string_literal: true

module Elevenlabs
  module Types
    # RFC 9964 public AKP JWK for verifying upstream Speech Engine ML-DSA-44 JWTs.
    class SpeechEnginePublicJwk < ::Elevenlabs::Internal::Types::Model
      # Key identifier matching the JWT header `kid`.
      field :kid, -> { String }, optional: false, nullable: false
      # JSON Web Key type (RFC 9964 Algorithm Key Pair).
      field :kty, -> { ::Elevenlabs::Types::SpeechEnginePublicJwkKty }, optional: true, nullable: false
      # JWT signing algorithm (NIST FIPS 204 / RFC 9964).
      field :alg, -> { ::Elevenlabs::Types::SpeechEnginePublicJwkAlg }, optional: true, nullable: false
      # Public key use.
      field :use, -> { ::Elevenlabs::Types::SpeechEnginePublicJwkUse }, optional: true, nullable: false
      # Base64url-encoded 1,312-byte ML-DSA-44 public key (NIST FIPS 204 / RFC 9964).
      field :pub, -> { String }, optional: false, nullable: false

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

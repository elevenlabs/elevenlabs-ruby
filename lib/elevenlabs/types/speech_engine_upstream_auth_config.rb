# frozen_string_literal: true

module Elevenlabs
  module Types
    # Public verification metadata for authenticating inbound Speech Engine connections from ElevenLabs.
    class SpeechEngineUpstreamAuthConfig < ::Elevenlabs::Internal::Types::Model
      # Expected JWT `iss` claim for `X-ElevenLabs-Speech-Engine-Signature` tokens minted by this stack for the workspace.
      field :issuer, -> { String }, optional: true, nullable: true
      # Active ML-DSA-44 public JWKs (RFC 9964 `kty: AKP`) used to verify the ML-DSA-44 JWT carried in the `X-ElevenLabs-Speech-Engine-Signature` header on inbound Speech Engine WebSocket connections.
      field :keys, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SpeechEnginePublicJwk] }, optional: true, nullable: false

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

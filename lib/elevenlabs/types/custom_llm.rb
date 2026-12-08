# frozen_string_literal: true

module Elevenlabs
  module Types
    class CustomLlm < ::Elevenlabs::Internal::Types::Model
      # The URL of the Chat Completions compatible endpoint
      field :url, -> { String }, optional: false, nullable: false
      # The model ID to be used if URL serves multiple models
      field :model_id, -> { String }, optional: true, nullable: true
      # The API key for authentication. Either a workspace secret reference {'secret_id': '...'} or an environment variable reference {'env_var_label': '...'}.
      field :api_key, -> { ::Elevenlabs::Types::CustomLlmAPIKey }, optional: true, nullable: true
      # Optional workspace auth connection for authentication. Only auth connections that produce an Authorization Bearer token are supported; Basic auth, mTLS, custom header, and URL secret auth connections are not supported.
      field :auth_connection, -> { ::Elevenlabs::Types::CustomLlmAuthConnection }, optional: true, nullable: true
      # Optional mTLS auth connection. When set, its client certificate is used for the TLS handshake with the LLM endpoint and, when auth_connection is OAuth2 client credentials or OAuth2 JWT, with its token endpoint too. Application auth stays on auth_connection or api_key. auth_connection must then be OAuth2 client credentials, OAuth2 JWT or bearer.
      field :mtls_auth_connection, -> { ::Elevenlabs::Types::CustomLlmMtlsAuthConnection }, optional: true, nullable: true
      # Headers that should be included in the request
      field :request_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::CustomLlmRequestHeadersValue] }, optional: true, nullable: false
      # The API version to use for the request
      field :api_version, -> { String }, optional: true, nullable: true
      field :api_type, -> { ::Elevenlabs::Types::CustomLlmapiType }, optional: true, nullable: false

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

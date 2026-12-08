# frozen_string_literal: true

module Elevenlabs
  module Types
    class WebhookToolAPISchemaConfigOutput < ::Elevenlabs::Internal::Types::Model
      # Headers that should be included in the request
      field :request_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::WebhookToolAPISchemaConfigOutputRequestHeadersValue] }, optional: true, nullable: false
      # The URL that the webhook will be sent to. May include path parameters, e.g. https://example.com/agents/{agent_id}
      field :url, -> { String }, optional: false, nullable: false
      # The HTTP method to use for the webhook
      field :method_, -> { ::Elevenlabs::Types::WebhookToolAPISchemaConfigOutputMethod }, optional: true, nullable: false, api_name: 'method'
      # Schema for path parameters, if any. The keys should match the placeholders in the URL.
      field :path_params_schema, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::LiteralJSONSchemaProperty] }, optional: true, nullable: false
      # Schema for any query params, if any. These will be added to end of the URL as query params. Note: properties in a query param must all be literal types
      field :query_params_schema, -> { ::Elevenlabs::Types::QueryParamsJSONSchemaOutput }, optional: true, nullable: true
      # Schema for the body parameters, if any. Used for POST/PATCH/PUT requests. The schema should be an object which will be sent as the json body
      field :request_body_schema, -> { ::Elevenlabs::Types::ObjectJSONSchemaPropertyOutput }, optional: true, nullable: false
      # Schema describing the expected response body structure. For documentation only; not surfaced to the LLM.
      field :response_body_schema, -> { ::Elevenlabs::Types::ObjectJSONSchemaPropertyOutput }, optional: true, nullable: false
      # Optional allow-list filter applied to the response before the LLM sees it, so large responses don't pollute the context. Defaults to the full response.
      field :response_filter, -> { ::Elevenlabs::Types::ResponseFilter }, optional: true, nullable: false
      # Content type for the request body. Only applies to POST/PUT/PATCH requests.
      field :content_type, -> { ::Elevenlabs::Types::WebhookToolAPISchemaConfigOutputContentType }, optional: true, nullable: false
      # URL placeholders resolved from the auth connection (e.g. secrets injected via UrlSecretAuthConnection) rather than from path_params_schema.
      field :auth_resolved_params, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Optional auth connection to use for authentication with this webhook
      field :auth_connection, -> { ::Elevenlabs::Types::WebhookToolAPISchemaConfigOutputAuthConnection }, optional: true, nullable: true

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

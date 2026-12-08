# frozen_string_literal: true

module Elevenlabs
  module Types
    # Settings for creating an HMAC-authenticated webhook
    class WebhookHmacSettings < ::Elevenlabs::Internal::Types::Model
      # The authentication type for this webhook
      field :auth_type, -> { ::Elevenlabs::Types::WebhookHmacSettingsAuthType }, optional: false, nullable: false
      # The display name for this webhook
      field :name, -> { String }, optional: false, nullable: false
      # The HTTPS callback URL that will be called when this webhook is triggered
      field :webhook_url, -> { String }, optional: false, nullable: false
      # Optional custom request headers to include with each webhook delivery
      field :request_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: true
      # Field names whose values the delivery log hides when it shows the request payload, matched at any depth, ignoring case and punctuation such as _ or -. Fields with secret-looking names, such as tokens and passwords, are always hidden. The stored log and redeliveries keep the original values. At most 50 names, each 1 to 128 characters, with no whitespace, dots or wildcards.
      field :log_redacted_fields, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false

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

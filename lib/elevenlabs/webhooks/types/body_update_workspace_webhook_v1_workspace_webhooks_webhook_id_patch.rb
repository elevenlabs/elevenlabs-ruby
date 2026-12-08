# frozen_string_literal: true

module Elevenlabs
  module Webhooks
    module Types
      class BodyUpdateWorkspaceWebhookV1WorkspaceWebhooksWebhookIDPatch < ::Elevenlabs::Internal::Types::Model
        # The unique ID for the webhook
        field :webhook_id, -> { String }, optional: false, nullable: false
        # Whether to disable or enable the webhook
        field :is_disabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
        # The display name of the webhook (used for display purposes only).
        field :name, -> { String }, optional: false, nullable: false
        # Whether to enable automatic retries for transient failures (5xx, 429, timeout)
        field :retry_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # A list of request headers to include with the webhook delivery (optional)
        field :request_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: true
        # The complete set of workspace-level events this webhook should be subscribed to. The webhook is added to the events in the list and removed from any not in the list. Omit to leave the current event subscriptions unchanged.
        field :events, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::WorkspaceWebhookEventType] }, optional: true, nullable: true
        # Field names whose values the delivery log hides when it shows the request payload, matched at any depth, ignoring case and punctuation such as _ or -. Fields with secret-looking names, such as tokens and passwords, are always hidden. The stored log and redeliveries keep the original values. At most 50 names, each 1 to 128 characters, with no whitespace, dots or wildcards.
        field :log_redacted_fields, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class ConvAiWebhooks < ::Elevenlabs::Internal::Types::Model
      field :post_call_webhook_id, -> { String }, optional: true, nullable: true
      # List of event types to send via webhook. Options: transcript, audio, call_initiation_failure, answering_machine_detection, unredacted_transcript, unredacted_audio.
      field :events, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::WebhookEventType] }, optional: true, nullable: false
      field :transcript_format, -> { ::Elevenlabs::Types::WebhookTranscriptFormat }, optional: true, nullable: false
      # When the transcript format is OpenTelemetry, send the webhook envelope around the OTLP export. Set false to POST the export itself. Stored as true for every other transcript format.
      field :include_envelope, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # When true, JSON post-call transcription webhooks omit the turn-by-turn transcript. Analysis, metadata, and other conversation fields are still sent. Ignored for OpenTelemetry transcript format.
      field :exclude_transcript, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # When true, JSON post-call transcription and analysis webhooks send a smaller payload with the same structure. It leaves out:
      # - null, `{}` and `[]` fields, and `false` booleans in transcript turns (a missing boolean means `false`);
      # - fields that repeat another one, such as the `analysis` `*_list` copies (the keyed results and `scoped` stay), `detailed_model_usage`, `system__conversation_history`, the `system__time` variables, and a tool result's parsed `result`;
      # - `metadata.features_usage` and each data collection item's `json_schema.description`.
      #
      # Combines with `exclude_transcript`. Ignored for the OpenTelemetry format.
      field :lite_payload, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # When true, post-call audio webhooks carry a download link to the stored recording (`audio_url`, valid for 24 hours) instead of the base64 MP3 (`full_audio`). Cannot be enabled in zero retention mode or with conversation encryption. The MP3 is still sent when the recording is not stored, and for unredacted audio.
      field :audio_as_url, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # DEPRECATED: Use 'events' field instead. Whether to send audio data with post-call webhooks for ConvAI conversations
      field :send_audio, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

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

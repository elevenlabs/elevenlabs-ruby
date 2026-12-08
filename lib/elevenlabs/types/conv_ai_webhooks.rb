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

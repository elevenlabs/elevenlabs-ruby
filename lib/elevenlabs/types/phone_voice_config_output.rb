# frozen_string_literal: true

module Elevenlabs
  module Types
    class PhoneVoiceConfigOutput < ::Elevenlabs::Internal::Types::Model
      # How long to ring the recipient before giving up, in seconds. Note that this will also be limited by the provider's own constraints.
      field :ringing_timeout_secs, -> { Integer }, optional: true, nullable: false
      # Whether to record the call using Twilio call recording. Ignored for non-Twilio providers. Recordings are stored in your Twilio account.
      field :twilio_call_recording_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Configuration for Twilio's carrier-level answering machine detection (AMD). Omit or set to null to disable it. Ignored for non-Twilio providers and for inbound calls. The resulting verdict is delivered as its own `answering_machine_detection` webhook event, which requires that event to be enabled on the workspace or agent webhook settings; it is not part of the conversation or the post-call webhook. Detection runs asynchronously so it never delays the start of the conversation, and the verdict can arrive at any point during the call -- with `detect_message_end`, even after it has ended. Twilio bills separately for AMD.
      field :twilio_machine_detection, -> { ::Elevenlabs::Types::TwilioMachineDetectionConfig }, optional: true, nullable: false
      field :mode, -> { ::Elevenlabs::Types::PhoneVoiceConfigOutputMode }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(ringing_timeout_secs, 'ringing_timeout_secs', min: 1, max: 999)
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

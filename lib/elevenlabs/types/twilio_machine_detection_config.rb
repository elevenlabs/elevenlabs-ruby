# frozen_string_literal: true

module Elevenlabs
  module Types
    # How to run Twilio's carrier-level answering machine detection (AMD) on a call.
    class TwilioMachineDetectionConfig < ::Elevenlabs::Internal::Types::Model
      # Which Twilio answering-machine-detection (AMD) mode to request for a call.
      #
      # `enable` returns a verdict as soon as Twilio can tell a human from a machine.
      # `detect_message_end` additionally waits for the greeting to finish, which is what
      # distinguishes the `machine_end_*` verdicts, at the cost of a later result.
      field :mode, -> { ::Elevenlabs::Types::TwilioMachineDetectionMode }, optional: true, nullable: false
      # Actions to take on the call per AMD verdict. Each action can appear in at most one rule, so list all of its verdicts together. Verdicts without a rule leave the call running.
      field :actions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TwilioMachineDetectionRule] }, optional: true, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # Allows the agent to detect when a voicemail system is encountered.
    #
    # This tool should be invoked by the LLM when it detects that the call has been
    # answered by a voicemail system rather than a human. If a voicemail message
    # is configured, it will be played; otherwise the call will end immediately.
    class VoicemailDetectionToolConfig < ::Elevenlabs::Internal::Types::Model
      field :system_tool_type, -> { ::Elevenlabs::Types::VoicemailDetectionToolConfigSystemToolType }, optional: true, nullable: false
      # Optional message to leave on voicemail when detected. If not provided, the call will end immediately when voicemail is detected. Supports dynamic variables (e.g., {{system__time}}, {{system__call_duration_secs}}, {{custom_variable}}).
      field :voicemail_message, -> { String }, optional: true, nullable: true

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

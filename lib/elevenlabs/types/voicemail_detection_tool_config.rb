# frozen_string_literal: true

module Elevenlabs
  module Types
    # End the call when the agent detects a voicemail greeting instead of a human.
    #
    # The agent can leave a spoken message before hanging up, run a saved tool
    # after the call ends, do both, or do neither.
    class VoicemailDetectionToolConfig < ::Elevenlabs::Internal::Types::Model
      field :system_tool_type, -> { ::Elevenlabs::Types::VoicemailDetectionToolConfigSystemToolType }, optional: true, nullable: false
      # Optional message to leave on voicemail when detected. If not provided, the call will end immediately when voicemail is detected. Supports dynamic variables (e.g., {{system__time}}, {{system__call_duration_secs}}, {{custom_variable}}).
      field :voicemail_message, -> { String }, optional: true, nullable: true
      # ID of an existing workspace webhook, integration webhook, or code tool. Set this on the agent, not a workflow node. When voicemail is detected, the agent collects the tool's inputs and runs it after the call ends, even if no voicemail_message is set. For example, select a tool that sends the recipient a WhatsApp message. Set to null for no follow-up. The tool does not run in simulations or in workspaces that require PCI compliance.
      field :follow_up_tool_id, -> { String }, optional: true, nullable: true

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

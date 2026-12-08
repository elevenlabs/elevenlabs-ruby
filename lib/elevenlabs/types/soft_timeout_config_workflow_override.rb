# frozen_string_literal: true

module Elevenlabs
  module Types
    class SoftTimeoutConfigWorkflowOverride < ::Elevenlabs::Internal::Types::Model
      # Time in seconds before showing the predefined message while waiting for LLM response. Set to -1 to disable.
      field :timeout_seconds, -> { Float }, optional: true, nullable: true
      # Message to show when the first soft timeout is reached while waiting for LLM response. Supports dynamic variables (e.g., {{system__time}}, {{custom_variable}}).
      field :message, -> { String }, optional: true, nullable: true
      # Extra static filler messages for subsequent soft timeouts in the same LLM generation. The first timeout uses `message`. If fewer messages are configured than `max_soft_timeouts_per_generation`, the last configured message is repeated; otherwise a built-in filler is used.
      field :additional_soft_timeout_messages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # If enabled, the soft timeout message will be generated dynamically instead of using the static message.
      field :use_llm_generated_message, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # If enabled, shuffle the order of static soft timeout messages once at the start of each turn. Only applies when use_llm_generated_message is false.
      field :randomize_fillers, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Maximum filler messages while waiting for a single LLM response. Fires every timeout_seconds until the LLM streams content or this limit is reached.
      field :max_soft_timeouts_per_generation, -> { Integer }, optional: true, nullable: true
      # If enabled, leave a short pause after a filler message before the agent's response, so the two do not run together.
      field :pause_after_filler, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Custom prompt for generating the soft timeout filler message when use_llm_generated_message is enabled. Recent conversation context is provided as a separate user message. If not set, the default prompt will be used. Supports dynamic variables (e.g., {{system__time}}, {{custom_variable}}).
      field :llm_generated_message_prompt_override, -> { String }, optional: true, nullable: true
      # When true, soft timeout fillers are suppressed until the conversation has at least one real user message. Prevents fillers during the agent's opening turn (e.g. workflow generate-immediately / tool calls before the user speaks).
      field :disable_until_first_user_message, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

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

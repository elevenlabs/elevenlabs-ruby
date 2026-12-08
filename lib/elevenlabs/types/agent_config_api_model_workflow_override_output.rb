# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentConfigAPIModelWorkflowOverrideOutput < ::Elevenlabs::Internal::Types::Model
      # If non-empty, the first message the agent will say. If empty, the agent waits for the user to start the discussion.
      field :first_message, -> { String }, optional: true, nullable: true
      # Language of the agent - used for ASR and TTS
      field :language, -> { String }, optional: true, nullable: true
      # When enabled, the agent mixes English words and phrases into responses in Hindi, Malayalam, Telugu, or Kannada.
      field :hinglish_mode, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Configuration for dynamic variables
      field :dynamic_variables, -> { ::Elevenlabs::Types::DynamicVariablesConfigWorkflowOverride }, optional: true, nullable: false
      # If true, the user will not be able to interrupt the agent while the first message is being delivered.
      field :disable_first_message_interruptions, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # If non-empty, the message the agent will send when max conversation duration is reached.
      field :max_conversation_duration_message, -> { String }, optional: true, nullable: true
      # Per-channel response behavior overrides for text conversations. Built-in channel defaults apply when unset.
      field :text_behavior_overrides, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::BehaviorOverride] }, optional: true, nullable: true
      # The prompt for the agent
      field :prompt, -> { ::Elevenlabs::Types::PromptAgentAPIModelWorkflowOverrideOutput }, optional: true, nullable: true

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

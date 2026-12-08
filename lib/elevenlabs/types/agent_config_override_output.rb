# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentConfigOverrideOutput < ::Elevenlabs::Internal::Types::Model
      # If non-empty, the first message the agent will say. If empty, the agent waits for the user to start the discussion.
      field :first_message, -> { String }, optional: true, nullable: true
      # Language of the agent - used for ASR and TTS
      field :language, -> { String }, optional: true, nullable: true
      # If non-empty, the message the agent will send when max conversation duration is reached.
      field :max_conversation_duration_message, -> { String }, optional: true, nullable: true
      # The prompt for the agent
      field :prompt, -> { ::Elevenlabs::Types::PromptAgentAPIModelOverrideOutput }, optional: true, nullable: true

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

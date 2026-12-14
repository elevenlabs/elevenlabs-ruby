# frozen_string_literal: true

module Elevenlabs
  module Types
    class SubagentConfigOutput < ::Elevenlabs::Internal::Types::Model
      # Agents this agent can hand a single turn to.
      field :agents, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SubAgentOutput] }, optional: true, nullable: false
      # Lets this agent hand a single turn to a fresh copy of itself.
      field :self_subagent, -> { ::Elevenlabs::Types::SelfSubagent }, optional: true, nullable: false
      # Whether the agent says a short line before it runs a sub-agent. 'force' always asks it to, 'off' never does.
      field :pre_tool_speech, -> { ::Elevenlabs::Types::SubagentConfigOutputPreToolSpeech }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(agents, 'agents', max_items: 10)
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

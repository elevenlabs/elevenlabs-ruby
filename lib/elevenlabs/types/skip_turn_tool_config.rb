# frozen_string_literal: true

module Elevenlabs
  module Types
    # Allows the agent to explicitly skip its turn.
    #
    # This tool should be invoked by the LLM when the user indicates they would like
    # to think or take a short pause before continuing the conversation—e.g. when
    # they say: "Give me a second", "Let me think", or "One moment please".  After
    # calling this tool, the assistant should not speak until the user speaks
    # again, or if wait_timeout_secs is set, until that wait elapses and the
    # agent generates a check-in.
    class SkipTurnToolConfig < ::Elevenlabs::Internal::Types::Model
      field :system_tool_type, -> { ::Elevenlabs::Types::SkipTurnToolConfigSystemToolType }, optional: true, nullable: false
      # Seconds to wait after skip_turn before the agent generates a contextual check-in. The "End conversation after silence" timer is paused during the wait. -1 disables the wait: after skip_turn the agent stays silent until the caller speaks, and that timer keeps running. Applies to voice conversations only.
      field :wait_timeout_secs, -> { Float }, optional: true, nullable: false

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

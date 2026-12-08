# frozen_string_literal: true

module Elevenlabs
  module Types
    class SubAgentOutput < ::Elevenlabs::Internal::Types::Model
      # Whether to wait for the reply, or keep going and get it later in the conversation.
      field :execution_mode, -> { ::Elevenlabs::Types::SubAgentOutputExecutionMode }, optional: true, nullable: false
      # How long the agent may run before it's stopped.
      field :timeout_secs, -> { Integer }, optional: true, nullable: false
      # The agent to run. Must be in the same workspace.
      field :agent_id, -> { String }, optional: false, nullable: false
      # The branch to run. Defaults to the agent's live deployment.
      field :branch_id, -> { String }, optional: true, nullable: true
      # What the agent is for. Shown to the LLM when it picks an agent.
      field :description, -> { String }, optional: false, nullable: false
      # Values passed to the agent as dynamic variables.
      field :parameters, -> { ::Elevenlabs::Types::ObjectJSONSchemaPropertyOutput }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(timeout_secs, 'timeout_secs', min: 10, max: 3600)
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

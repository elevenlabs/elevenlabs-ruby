# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowSayNodeModelOutput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::WorkflowSayNodeModelOutputType }, optional: false, nullable: false
      # Human-readable label for the node used throughout the UI.
      field :label, -> { String }, optional: false, nullable: true
      field :position, -> { ::Elevenlabs::Types::PositionOutput }, optional: false, nullable: false
      # The ids of outgoing edges in the order they should be evaluated.
      field :edge_order, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      field :conversation_config, -> { ::Elevenlabs::Types::ConversationalConfigAPIModelWorkflowOverrideOutput }, optional: false, nullable: false
      # Accepted for consistency with subagent nodes but not used. Describe the message in `message.prompt`, or replace the system prompt with `conversation_config.agent.prompt.prompt`.
      field :additional_prompt, -> { String }, optional: false, nullable: false
      # Knowledge base documents available to the LLM while this node generates its message, in addition to the agent's documents.
      field :additional_knowledge_base, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::KnowledgeBaseLocator] }, optional: false, nullable: false
      # Accepted for consistency with subagent nodes but not used. A say node cannot call tools.
      field :additional_tool_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # Message spoken by this node. Use `literal` for exact text or `prompt` to have the LLM generate the message from a description.
      field :message, -> { ::Elevenlabs::Types::WorkflowSayNodeModelOutputMessage }, optional: false, nullable: false
      # When true, the workflow only moves to the next node after the message has been fully spoken.
      field :wait_for_speech_completion, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # When true, the node speaks its message and then waits for the user to reply before evaluating outgoing edges, so edges can branch on the reply. If the user stays silent, the workflow advances after the turn timeout.
      field :wait_for_user_response, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

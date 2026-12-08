# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowOverrideAgentNodeModelOutput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::WorkflowOverrideAgentNodeModelOutputType }, optional: false, nullable: false
      # Human-readable label for the node used throughout the UI.
      field :label, -> { String }, optional: false, nullable: true
      field :position, -> { ::Elevenlabs::Types::PositionOutput }, optional: false, nullable: false
      # The ids of outgoing edges in the order they should be evaluated.
      field :edge_order, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      field :conversation_config, -> { ::Elevenlabs::Types::ConversationalConfigAPIModelWorkflowOverrideOutput }, optional: false, nullable: false
      # Specific goal for this subagent. It will be added to the system prompt and can be used to further refine the agent's behavior in this specific context.
      field :additional_prompt, -> { String }, optional: false, nullable: false
      # Additional knowledge base documents that the subagent has access to. These will be used in addition to the main agent's documents.
      field :additional_knowledge_base, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::KnowledgeBaseLocator] }, optional: false, nullable: false
      # IDs of additional tools that the subagent has access to. These will be used in addition to the main agent's tools.
      field :additional_tool_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      field :entry_behavior, -> { ::Elevenlabs::Types::EntryBehavior }, optional: false, nullable: false
      # Lets the caller interrupt the response this node gives on entry. Ignored unless entry_behavior is "generate_immediately".
      field :allow_interruptions_on_entry, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

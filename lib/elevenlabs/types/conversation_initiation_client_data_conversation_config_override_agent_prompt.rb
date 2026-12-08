# frozen_string_literal: true

module Elevenlabs
  module Types
    # The prompt for the agent
    class ConversationInitiationClientDataConversationConfigOverrideAgentPrompt < ::Elevenlabs::Internal::Types::Model
      # The prompt for the agent
      field :prompt, -> { String }, optional: true, nullable: false
      # The LLM to query with the prompt and the chat history. If using data residency, the LLM must be supported in the data residency environment
      field :llm, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideAgentPromptLlm }, optional: true, nullable: false
      # Reasoning effort of the model. Only available for some models.
      field :reasoning_effort, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideAgentPromptReasoningEffort }, optional: true, nullable: false
      # A list of IDs of tools used by the agent
      field :tool_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Only applies as a conversation override, allowed whenever tool_ids may be overridden. When true, the overridden tool_ids is the full list of tools allowed in the conversation, including tools on workflow nodes. Ignored when set on the agent.
      field :tool_ids_strict, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # A list of Native MCP server ids to be used by the agent
      field :native_mcp_server_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # A list of knowledge bases to be used by the agent
      field :knowledge_base, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverrideAgentPromptKnowledgeBaseItem] }, optional: true, nullable: false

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

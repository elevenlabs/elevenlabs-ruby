# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentMessagesOverrides < ::Elevenlabs::Internal::Types::Model
      # The prompt for the agent
      field :prompt, -> { String }, optional: true, nullable: true
      # The LLM to query with the prompt and the chat history. If using data residency, the LLM must be supported in the data residency environment
      field :llm, -> { ::Elevenlabs::Types::Llm }, optional: true, nullable: false
      # Language of the agent
      field :language, -> { String }, optional: true, nullable: true
      # If set, only these tools are available in the conversation, including tools on workflow nodes. Each ID must be attached to the agent.
      field :tool_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # If set, the agent uses only these native MCP servers. Each ID must be attached to the agent.
      field :native_mcp_server_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # If set, the agent uses only these knowledge base documents. Each ID must be attached to the agent.
      field :knowledge_base_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # If set, only these procedures are available to the starting agent. Each ID must be attached to that agent. An empty list disables all of that agent's procedures. Not applied after an agent transfer. Requires enable_procedure_ids_from_client.
      field :procedure_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # Extra fields for the request body that goes to the custom LLM.
      field :custom_llm_extra_body, -> { Object }, optional: true, nullable: true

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

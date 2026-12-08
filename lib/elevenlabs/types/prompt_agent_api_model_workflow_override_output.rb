# frozen_string_literal: true

module Elevenlabs
  module Types
    class PromptAgentAPIModelWorkflowOverrideOutput < ::Elevenlabs::Internal::Types::Model
      # The prompt for the agent
      field :prompt, -> { String }, optional: true, nullable: true
      # The LLM to query with the prompt and the chat history. If using data residency, the LLM must be supported in the data residency environment
      field :llm, -> { ::Elevenlabs::Types::Llm }, optional: true, nullable: false
      # Reasoning effort of the model. Only available for some models.
      field :reasoning_effort, -> { ::Elevenlabs::Types::LlmReasoningEffort }, optional: true, nullable: false
      # Service tier of the model, trading a per-token price premium for higher token throughput. Only available for some models.
      field :service_tier, -> { ::Elevenlabs::Types::LlmServiceTier }, optional: true, nullable: false
      # Max number of tokens used for thinking. Use 0 to turn off if supported by the model.
      field :thinking_budget, -> { Integer }, optional: true, nullable: true
      # Enable model reasoning summaries. When disabled, we do not request summaries from provider if possible for faster TTFB. Not ZRM compatible.
      field :enable_reasoning_summary, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # The temperature for the LLM. Defaults to 0. Set to null to omit the parameter from the LLM request entirely (useful for custom LLMs that reject the temperature field).
      field :temperature, -> { Float }, optional: true, nullable: true
      # If greater than 0, maximum number of tokens the LLM can predict
      field :max_tokens, -> { Integer }, optional: true, nullable: true
      # A list of IDs of tools used by the agent
      field :tool_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # Only applies as a conversation override, allowed whenever tool_ids may be overridden. When true, the overridden tool_ids is the full list of tools allowed in the conversation, including tools on workflow nodes. Ignored when set on the agent.
      field :tool_ids_strict, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Built-in system tools to be used by the agent
      field :built_in_tools, -> { ::Elevenlabs::Types::BuiltInToolsWorkflowOverrideOutput }, optional: true, nullable: true
      # Enable parallel tool calling. When enabled, the agent can execute multiple tools in parallel within a single turn. Not supported by all models.
      field :enable_parallel_tool_calls, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # A list of MCP server ids to be used by the agent
      field :mcp_server_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # A list of Native MCP server ids to be used by the agent
      field :native_mcp_server_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # A list of knowledge bases to be used by the agent
      field :knowledge_base, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::KnowledgeBaseLocator] }, optional: true, nullable: true
      # Definition for a custom LLM if LLM field is set to 'CUSTOM_LLM'
      field :custom_llm, -> { ::Elevenlabs::Types::CustomLlm }, optional: true, nullable: false
      # Whether to remove the default personality lines from the system prompt
      field :ignore_default_personality, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Configuration for RAG
      field :rag, -> { ::Elevenlabs::Types::RagConfigWorkflowOverrideOutput }, optional: true, nullable: true
      # Timezone for displaying current time in system prompt. If set, the current time will be included in the system prompt using this timezone. Must be a valid timezone name (e.g., 'America/New_York', 'Europe/London', 'UTC'). Recommended for accurate time-aware responses; without this, the agent has no knowledge of the current date/time unless you provide it via dynamic variables or tools, which can lead to incorrect or hallucinated time references.
      field :timezone, -> { String }, optional: true, nullable: true
      # Configuration for backup LLM cascading. Can be disabled, use system defaults, or specify custom order.
      field :backup_llm_config, -> { ::Elevenlabs::Types::PromptAgentAPIModelWorkflowOverrideOutputBackupLlmConfig }, optional: true, nullable: true
      # Time in seconds before cascading to backup LLM. Must be between 2 and 15 seconds.
      field :cascade_timeout_seconds, -> { Float }, optional: true, nullable: true
      # A list of tools that the agent can use over the course of the conversation, use tool_ids instead
      field :tools, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::PromptAgentAPIModelWorkflowOverrideOutputToolsItem] }, optional: true, nullable: true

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

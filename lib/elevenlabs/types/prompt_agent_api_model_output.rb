# frozen_string_literal: true

module Elevenlabs
  module Types
    class PromptAgentAPIModelOutput < ::Elevenlabs::Internal::Types::Model
      # The prompt for the agent
      field :prompt, -> { String }, optional: true, nullable: false
      field :llm, -> { ::Elevenlabs::Types::Llm }, optional: true, nullable: false
      # Reasoning effort of the model. Only available for some models.
      field :reasoning_effort, -> { ::Elevenlabs::Types::LlmReasoningEffort }, optional: true, nullable: false
      # Request-time processing tier for a model.
      #
      # STANDARD: default price and throughput.
      # FAST: pays a per-token price premium for higher throughput / lower latency.
      #     See OpenAI's fast mode: https://openai.com/api-fast-mode/ and, for Gemini, Vertex
      #     Priority PayGo: https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/priority-paygo
      field :service_tier, -> { ::Elevenlabs::Types::LlmServiceTier }, optional: true, nullable: false
      # Max number of tokens used for thinking. Use 0 to turn off if supported by the model.
      field :thinking_budget, -> { Integer }, optional: true, nullable: true
      # Enable model reasoning summaries. When disabled, we do not request summaries from provider if possible for faster TTFB. Not ZRM compatible.
      field :enable_reasoning_summary, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The temperature for the LLM. Defaults to 0. Set to null to omit the parameter from the LLM request entirely (useful for custom LLMs that reject the temperature field).
      field :temperature, -> { Float }, optional: true, nullable: true
      # If greater than 0, maximum number of tokens the LLM can predict
      field :max_tokens, -> { Integer }, optional: true, nullable: false
      # A list of IDs of tools used by the agent
      field :tool_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Only applies as a conversation override, allowed whenever tool_ids may be overridden. When true, the overridden tool_ids is the full list of tools allowed in the conversation, including tools on workflow nodes. Ignored when set on the agent.
      field :tool_ids_strict, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # System tools a conversational agent can be given.
      #
      # Deliberately not named ConversationalBuiltInTools: BuiltInToolsInput and
      # BuiltInToolsOutput are part of the public API spec and the generated SDKs.
      field :built_in_tools, -> { ::Elevenlabs::Types::BuiltInToolsOutput }, optional: true, nullable: false
      # Enable parallel tool calling. When enabled, the agent can execute multiple tools in parallel within a single turn. Not supported by all models.
      field :enable_parallel_tool_calls, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # A list of MCP server ids to be used by the agent
      field :mcp_server_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # A list of Native MCP server ids to be used by the agent
      field :native_mcp_server_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # A list of knowledge bases to be used by the agent
      field :knowledge_base, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::KnowledgeBaseLocator] }, optional: true, nullable: false
      # Definition for a custom LLM if LLM field is set to 'CUSTOM_LLM'
      field :custom_llm, -> { ::Elevenlabs::Types::CustomLlm }, optional: true, nullable: false
      # Whether to remove the default personality lines from the system prompt
      field :ignore_default_personality, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      field :rag, -> { ::Elevenlabs::Types::RagConfigOutput }, optional: true, nullable: false
      # Timezone for displaying current time in system prompt. If set, the current time will be included in the system prompt using this timezone. Must be a valid timezone name (e.g., 'America/New_York', 'Europe/London', 'UTC'). Recommended for accurate time-aware responses; without this, the agent has no knowledge of the current date/time unless you provide it via dynamic variables or tools, which can lead to incorrect or hallucinated time references.
      field :timezone, -> { String }, optional: true, nullable: true
      # Configuration for backup LLM cascading. Can be disabled, use system defaults, or specify custom order.
      field :backup_llm_config, -> { ::Elevenlabs::Types::PromptAgentAPIModelOutputBackupLlmConfig }, optional: true, nullable: false
      # Time in seconds before cascading to backup LLM. Must be between 2 and 15 seconds.
      field :cascade_timeout_seconds, -> { Float }, optional: true, nullable: false
      # A list of tools that the agent can use over the course of the conversation, use tool_ids instead
      field :tools, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::PromptAgentAPIModelOutputToolsItem] }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(mcp_server_ids, 'mcp_server_ids', max_items: 10)
        ::Elevenlabs::Validator.validate_array!(native_mcp_server_ids, 'native_mcp_server_ids', max_items: 10)
        Validator.validate_number!(cascade_timeout_seconds, 'cascade_timeout_seconds', min: 2, max: 15)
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

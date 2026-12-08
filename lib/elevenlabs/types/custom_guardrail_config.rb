# frozen_string_literal: true

module Elevenlabs
  module Types
    # Single custom guardrail configuration
    class CustomGuardrailConfig < ::Elevenlabs::Internal::Types::Model
      field :is_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # User-facing name for this guardrail
      field :name, -> { String }, optional: false, nullable: false
      # Instruction describing what to block, e.g. 'don't talk about politics'
      field :prompt, -> { String }, optional: false, nullable: false
      field :execution_mode, -> { ::Elevenlabs::Types::GuardrailExecutionMode }, optional: true, nullable: false
      # LLM model to use for custom guardrail evaluation
      field :model, -> { ::Elevenlabs::Types::CustomGuardrailConfigModel }, optional: true, nullable: false
      # Request-time processing tier for a model.
      #
      # STANDARD: default price and throughput.
      # FAST: pays a per-token price premium for higher throughput / lower latency.
      #     See OpenAI's fast mode: https://openai.com/api-fast-mode/ and, for Gemini, Vertex
      #     Priority PayGo: https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/priority-paygo
      field :service_tier, -> { ::Elevenlabs::Types::LlmServiceTier }, optional: true, nullable: false
      # How much recent history the guardrail sees before the reply it evaluates, counted in user messages (the agent replies between them are included too). The guardrail always gets a single <conversation_history> transcript ending in the evaluated reply, marked 'AGENT [current reply]:'. 0 (default) adds no prior history (just that line); 1 adds the latest user message onward.
      field :history_message_count, -> { Integer }, optional: true, nullable: false
      field :trigger_action, -> { ::Elevenlabs::Types::CustomGuardrailConfigTriggerAction }, optional: true, nullable: false
      # Have the LLM write a rationale before each decision. This improves accuracy and records why the guardrail triggered, but adds latency and token cost. Disabling is recommended only for simple rules or models with adaptive reasoning.
      field :include_rationale, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Evaluate once against the complete non-TTS response instead of cumulative partials. Requires blocking mode.
      field :evaluate_full_response_only, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(name, 'name', min_length: 1, max_length: 500)
        ::Elevenlabs::Validator.validate_string!(prompt, 'prompt', min_length: 1, max_length: 10_000)
        ::Elevenlabs::Validator.validate_integer!(history_message_count, 'history_message_count', min: 0, max: 100)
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

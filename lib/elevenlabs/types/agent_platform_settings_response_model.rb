# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentPlatformSettingsResponseModel < ::Elevenlabs::Internal::Types::Model
      # Settings to evaluate an agent's performance.
      # Agents are evaluated against a set of criteria, with success being defined as meeting some combination of those criteria.
      field :evaluation, -> { ::Elevenlabs::Types::EvaluationSettingsOutput }, optional: true, nullable: false
      field :widget, -> { ::Elevenlabs::Types::WidgetConfig }, optional: true, nullable: false
      # Data collection fields, keyed by ID. Each field is stored as an analysis item attached to the agent (see analysis_items).
      field :data_collection, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::AnalysisProperty] }, optional: true, nullable: false
      # Scope per data collection item ID. Missing keys default to conversation scope.
      field :data_collection_scopes, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::AnalysisScope] }, optional: true, nullable: false
      # Analysis items (evaluation criteria and data collection fields) attached to the agent by reference. They are the source of truth for the agent's analysis. Writing evaluation.criteria or data_collection inline is still supported: a new entry creates an item, and changing an entry publishes a new version of its attached item, which every agent using that item picks up. To attach or detach an existing item, use the analysis item attachments endpoint. None means the agent has no attached items yet, and its inline fields are used as they are.
      field :analysis_items, -> { ::Elevenlabs::Types::AgentAnalysisItemsOutput }, optional: true, nullable: true
      field :overrides, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConfigOutput }, optional: true, nullable: false
      field :workspace_overrides, -> { ::Elevenlabs::Types::AgentWorkspaceOverridesOutput }, optional: true, nullable: false
      # Settings for agent testing configuration.
      field :testing, -> { ::Elevenlabs::Types::AgentTestingSettings }, optional: true, nullable: false
      # Whether the agent is archived
      field :archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :guardrails, -> { ::Elevenlabs::Types::GuardrailsV1Output }, optional: true, nullable: false
      # Language for all conversation analysis outputs (summaries, titles, evaluation rationales, data collection rationales). If not set, the language will be inferred from the conversation. Must be one of the supported conversation languages.
      field :summary_language, -> { String }, optional: true, nullable: true
      # When enabled, a conversation transcript is automatically translated to the viewer's application language when they open the transcript page. If not set or false, transcripts are shown in their original language unless the viewer manually selects a translation.
      field :auto_translate_transcript_to_app_language, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      field :auth, -> { ::Elevenlabs::Types::AuthSettings }, optional: true, nullable: false
      field :call_limits, -> { ::Elevenlabs::Types::AgentCallLimits }, optional: true, nullable: false
      field :queueing_config, -> { ::Elevenlabs::Types::AgentQueueingConfig }, optional: true, nullable: false
      field :privacy, -> { ::Elevenlabs::Types::PrivacyConfigOutput }, optional: true, nullable: false
      # The trust context in which the agent operates.
      #
      # UNKNOWN: not yet classified (existing agents created before this feature).
      # LOW: serves untrusted external participants (e.g. customer support, sales) —
      #      outputs should be vetted and tool access scoped.
      # HIGH: serves the owner (e.g. personal assistant) — full tool access is appropriate.
      field :trust_context, -> { ::Elevenlabs::Types::AgentTrustContext }, optional: true, nullable: false
      field :analysis_llm, -> { ::Elevenlabs::Types::Llm }, optional: true, nullable: false
      # Per-agent topic-discovery configuration. Cadence and analysis window are
      # managed internally; this only exposes the customer-facing on/off toggle.
      field :topic_discovery, -> { Object }, optional: true, nullable: false
      field :sentiment_analysis, -> { Object }, optional: true, nullable: false
      # Agent-level alerting configuration overriding workspace settings.
      field :alerting, -> { ::Elevenlabs::Types::AlertingSettingsResponse }, optional: true, nullable: true
      field :safety, -> { ::Elevenlabs::Types::SafetyResponseModel }, optional: true, nullable: false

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

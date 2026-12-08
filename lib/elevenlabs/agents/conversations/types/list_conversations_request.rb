# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Types
        class ListConversationsRequest < ::Elevenlabs::Internal::Types::Model
          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true

          # Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
          field :agent_id, -> { String }, optional: true, nullable: true

          # Filter conversations where any of these agents participated. Can not exceed 50 values.
          field :visited_agent_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations where any of these agent branches participated. Can not exceed 50 values.
          field :visited_agent_branch_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations where any of these procedures were triggered. Can not exceed 50 values.
          field :triggered_procedure_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # The result of the success evaluation
          field :call_successful, -> { ::Elevenlabs::Types::EvaluationResultFilter }, optional: true, nullable: true

          # Unix timestamp (in seconds) to filter conversations up to this start date.
          field :call_start_before_unix, -> { Integer }, optional: true, nullable: true

          # Unix timestamp (in seconds) to filter conversations after to this start date.
          field :call_start_after_unix, -> { Integer }, optional: true, nullable: true

          # Minimum call duration in seconds.
          field :call_duration_min_secs, -> { Integer }, optional: true, nullable: true

          # Maximum call duration in seconds.
          field :call_duration_max_secs, -> { Integer }, optional: true, nullable: true

          # Maximum overall rating (1-5).
          field :rating_max, -> { Integer }, optional: true, nullable: true

          # Minimum overall rating (1-5).
          field :rating_min, -> { Integer }, optional: true, nullable: true

          # Filter conversations with user feedback comments.
          field :has_feedback_comment, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Filter conversations by the user ID who initiated them.
          field :user_id, -> { String }, optional: true, nullable: true

          # Evaluation filters. Repeat param. Format: criteria_id:result where result is one of success|failure|unknown. Example: eval=value_framing:success
          field :evaluation_params, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Data collection filters. Repeat param. Format: id:op:value where op is one of eq|neq|gt|gte|lt|lte|in. For in, pipe-delimit values. An empty value matches conversations where the field was not collected (id:eq:), and neq with an empty value matches where it was (id:neq:). eq is exact equality. gt|gte|lt|lte require a numeric value.
          field :data_collection_params, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Dynamic variable filters. Repeat param. Format: name:op:value where op is one of eq|neq|gt|gte|lt|lte|in. For in, pipe-delimit values. An empty value matches conversations where the variable was not set (name:eq:), and neq with an empty value matches where it was (name:neq:). eq is exact equality. gt|gte|lt|lte require a numeric value. Names containing ':' cannot be expressed.
          field :dynamic_variable_params, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # A single data collection filter, for callers that can only send one scalar value per query param. Same format as data_collection_params (id:op:value); combined with it when both are given.
          field :data_collection_filter, -> { String }, optional: true, nullable: true

          # A single dynamic variable filter, for callers that can only send one scalar value per query param. Same format as dynamic_variable_params (name:op:value); combined with it when both are given.
          field :dynamic_variable_filter, -> { String }, optional: true, nullable: true

          # Data collection field IDs to include in each conversation summary. Repeat param. When omitted, data_collection_results is not returned.
          field :data_collection_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Evaluation criteria IDs to include in each conversation summary. Repeat param. When omitted, evaluation_criteria_results is not returned.
          field :evaluation_criteria_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations by tool names used during the call.
          field :tool_names, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations by tool names that had successful calls.
          field :tool_names_successful, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations by tool names that had errored calls.
          field :tool_names_errored, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations by IDs of tools used during the call. Use '__system_<tool_name>' for system tools. Unlike tool_names, distinguishes between tools that share a name.
          field :tool_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations by IDs of tools that had successful calls.
          field :tool_ids_successful, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations by IDs of tools that had errored calls.
          field :tool_ids_errored, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Also match tool calls that never ran.
          field :include_invalid_tool_calls, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Filter conversations by detected main language (language code).
          field :main_languages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations by agent phone number IDs.
          field :phone_number_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations by agent WhatsApp number IDs.
          field :whatsapp_phone_number_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # How many conversations to return at maximum. Can not exceed 100, defaults to 30.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Whether to include transcript summaries in the response.
          field :summary_mode, -> { ::Elevenlabs::Agents::Conversations::Types::ListConversationsRequestSummaryMode }, optional: true, nullable: true

          # Full-text or fuzzy search over transcript messages
          field :search, -> { String }, optional: true, nullable: true

          field :conversation_initiation_source, -> { ::Elevenlabs::Types::ConversationInitiationSource }, optional: true, nullable: true

          field :text_only, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Restrict results to a single conversation product surface.
          field :conversation_product_type, -> { ::Elevenlabs::Types::ConversationProduct }, optional: true, nullable: true

          # Filter conversations by branch ID.
          field :branch_id, -> { String }, optional: true, nullable: true

          # Filter conversations by version ID.
          field :version_id, -> { String }, optional: true, nullable: true

          # Filter conversations by parent conversation ID for subagent conversations.
          field :parent_conversation_id, -> { String }, optional: true, nullable: true

          # Filter conversations by topic IDs assigned during topic discovery.
          field :topic_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Exclude conversations with the given statuses. Useful for hiding in-progress / processing conversations from list views.
          field :exclude_statuses, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Agents::Conversations::Types::ListConversationsRequestExcludeStatusesItem] }, optional: true, nullable: true

          # Filter conversations by conversation tag IDs assigned via the conversation-tags endpoints.
          field :tag_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter conversations to only those that entered the given node.
          field :workflow_node_entered_id, -> { String }, optional: true, nullable: true

          # Filter conversations by their stored termination_reason (metadata.termination_reason). Repeat param to match any of several.
          field :termination_reasons, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # Filter to conversations where a guardrail of any of these types triggered (metadata.triggered_guardrails.guardrail_type). Repeat param to match any of several.
          field :guardrail_types, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::GuardrailType] }, optional: true, nullable: true

          # Filter to conversations where a custom guardrail with any of these names triggered (metadata.triggered_guardrails.guardrail_name). Only custom guardrails carry a name. Repeat param to match any of several.
          field :custom_guardrail_names, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

          # The direction to sort conversations by call start time. Defaults to descending (newest first).
          field :sort_direction, -> { ::Elevenlabs::Types::SortDirection }, optional: true, nullable: true
        end
      end
    end
  end
end

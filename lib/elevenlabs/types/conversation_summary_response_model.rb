# frozen_string_literal: true

module Elevenlabs
  module Types
    class ConversationSummaryResponseModel < ::Elevenlabs::Internal::Types::Model
      field :agent_id, -> { String }, optional: false, nullable: false
      field :branch_id, -> { String }, optional: true, nullable: true
      field :version_id, -> { String }, optional: true, nullable: true
      field :agent_name, -> { String }, optional: true, nullable: true
      field :conversation_id, -> { String }, optional: false, nullable: false
      field :start_time_unix_secs, -> { Integer }, optional: false, nullable: false
      field :call_duration_secs, -> { Integer }, optional: false, nullable: false
      # Total cost of the conversation in credits.
      field :cost, -> { Integer }, optional: true, nullable: true
      # Total fiat cost of the conversation in USD. `None` for conversations that predate fiat cost tracking.
      field :cost_fiat, -> { Float }, optional: true, nullable: true
      # Number of transcript turns with text; tool-only turns are not counted.
      field :message_count, -> { Integer }, optional: false, nullable: false
      # Number of user transcript turns with text; tool-only turns are not counted. `null` for older conversations before this field whose transcript was deleted.
      field :user_message_count, -> { Integer }, optional: true, nullable: true
      # Number of agent transcript turns with text; tool-only turns are not counted. `null` for older conversations before this field whose transcript was deleted.
      field :agent_message_count, -> { Integer }, optional: true, nullable: true
      field :status, -> { ::Elevenlabs::Types::ConversationSummaryResponseModelStatus }, optional: false, nullable: false
      field :termination_reason, -> { String }, optional: true, nullable: false
      field :call_successful, -> { ::Elevenlabs::Types::EvaluationSuccessResult }, optional: false, nullable: false
      field :call_success_score, -> { Float }, optional: true, nullable: true
      field :transcript_summary, -> { String }, optional: true, nullable: true
      field :call_summary_title, -> { String }, optional: true, nullable: true
      field :main_language, -> { String }, optional: true, nullable: true
      field :conversation_initiation_source, -> { ::Elevenlabs::Types::ConversationInitiationSource }, optional: true, nullable: false
      field :tool_names, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      field :direction, -> { ::Elevenlabs::Types::TelephonyDirection }, optional: true, nullable: false
      # The user's phone number for a call, SMS, or WhatsApp conversation, when available. For calls, this is the inbound caller or outbound destination.
      field :user_phone_number, -> { String }, optional: true, nullable: true
      # The agent's phone number for a call, SMS, or WhatsApp conversation, when available.
      field :agent_phone_number, -> { String }, optional: true, nullable: true
      field :rating, -> { Float }, optional: true, nullable: true
      field :sentiment_analysis, -> { ::Elevenlabs::Types::ConversationSentimentAnalysis }, optional: true, nullable: true
      field :data_collection_results, -> { Object }, optional: true, nullable: true
      field :evaluation_criteria_results, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::EvaluationCriteriaSummaryResult] }, optional: true, nullable: true
      # Conversation tag ids assigned to this conversation.
      field :tag_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false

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

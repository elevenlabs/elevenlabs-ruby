# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetConversationSummaryResponseModel < ::Elevenlabs::Internal::Types::Model
      field :conversation_id, -> { String }, optional: false, nullable: false
      field :agent_id, -> { String }, optional: false, nullable: false
      field :status, -> { ::Elevenlabs::Types::GetConversationSummaryResponseModelStatus }, optional: false, nullable: false
      # Short generated title for the conversation.
      field :call_summary_title, -> { String }, optional: true, nullable: true
      # Generated natural-language summary of the call.
      field :transcript_summary, -> { String }, optional: true, nullable: true
      field :call_successful, -> { ::Elevenlabs::Types::EvaluationSuccessResult }, optional: true, nullable: false
      # Number of plain chat message turns in the conversation.
      field :message_count, -> { Integer }, optional: false, nullable: false
      # The plain chat messages (role and text only). Included only when message_count does not exceed the requested max_messages; otherwise null and messages_omitted is true.
      field :messages, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ConversationSummaryMessageModel] }, optional: true, nullable: true
      # True when the chat messages were omitted because the conversation was too long. Fetch the full transcript for the messages.
      field :messages_omitted, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Guidance telling the agent how to get the full transcript.
      field :note, -> { String }, optional: false, nullable: false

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

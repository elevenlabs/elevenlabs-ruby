# frozen_string_literal: true

module Elevenlabs
  module Types
    class ReceptionConversationDetail < ::Elevenlabs::Internal::Types::Model
      field :conversation_id, -> { String }, optional: false, nullable: false
      field :workspace_id, -> { String }, optional: false, nullable: false
      # The receptionist that took the conversation.
      field :agent_id, -> { String }, optional: false, nullable: false
      field :channel, -> { ::Elevenlabs::Types::UsageChannel }, optional: false, nullable: false
      # Null off the phone.
      field :direction, -> { ::Elevenlabs::Types::ReceptionConversationDetailDirection }, optional: false, nullable: true
      # The telephony provider's id for the inbound leg, e.g. the Twilio CallSid; null off the phone.
      field :call_sid, -> { String }, optional: false, nullable: true
      field :status, -> { ::Elevenlabs::Types::ReceptionConversationDetailStatus }, optional: false, nullable: false
      field :start_time_unix_secs, -> { Integer }, optional: false, nullable: false
      field :call_duration_secs, -> { Integer }, optional: false, nullable: false
      # The conversation's usage, in the same shape as the usage API.
      field :usage, -> { ::Elevenlabs::Types::ReceptionConversationUsage }, optional: false, nullable: false
      field :analysis, -> { ::Elevenlabs::Types::ReceptionConversationAnalysis }, optional: false, nullable: false
      field :recording_available, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      field :transcript, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionTranscriptTurn] }, optional: false, nullable: false
      # Messages the caller left on the conversation.
      field :messages, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionConversationCallerMessage] }, optional: false, nullable: false
      # Questions the receptionist could not answer on the conversation.
      field :knowledge_gaps, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionConversationKnowledgeGap] }, optional: false, nullable: false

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

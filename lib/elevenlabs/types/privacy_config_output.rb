# frozen_string_literal: true

module Elevenlabs
  module Types
    class PrivacyConfigOutput < ::Elevenlabs::Internal::Types::Model
      # Whether to record the conversation
      field :record_voice, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The number of days to retain the conversation. -1 indicates there is no retention limit
      field :retention_days, -> { Integer }, optional: true, nullable: false
      # Whether to delete the transcript and PII
      field :delete_transcript_and_pii, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to delete the audio
      field :delete_audio, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to apply the privacy settings to existing conversations
      field :apply_to_existing_conversations, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to enable zero retention mode - no PII data is stored
      field :zero_retention_mode, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :conversation_history_redaction, -> { ::Elevenlabs::Types::ConversationHistoryRedactionConfig }, optional: true, nullable: false
      # Whether an agent remembers its end users, and how much of it it carries.
      field :user_memory, -> { ::Elevenlabs::Types::UserMemorySettingsOutput }, optional: true, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class SpeechEngineResponse < ::Elevenlabs::Internal::Types::Model
      # The speech engine resource ID
      field :speech_engine_id, -> { String }, optional: false, nullable: false
      # Human-readable name for the speech engine
      field :name, -> { String }, optional: false, nullable: false
      field :speech_engine, -> { ::Elevenlabs::Types::SpeechEngineConfig }, optional: false, nullable: false
      field :asr, -> { ::Elevenlabs::Types::AsrConversationalConfig }, optional: false, nullable: false
      field :tts, -> { ::Elevenlabs::Types::TtsConversationalConfigOutput }, optional: false, nullable: false
      field :turn, -> { ::Elevenlabs::Types::BaseTurnConfig }, optional: false, nullable: false
      field :vad, -> { ::Elevenlabs::Types::VadConfig }, optional: false, nullable: false
      field :conversation, -> { ::Elevenlabs::Types::ConversationConfigOutput }, optional: false, nullable: false
      field :privacy, -> { ::Elevenlabs::Types::PrivacyConfigOutput }, optional: false, nullable: false
      field :call_limits, -> { ::Elevenlabs::Types::AgentCallLimits }, optional: false, nullable: false
      field :auth, -> { ::Elevenlabs::Types::SpeechEngineAuthConfig }, optional: false, nullable: false
      # Public verification metadata for authenticating inbound Speech Engine connections from ElevenLabs.
      field :upstream_auth, -> { ::Elevenlabs::Types::SpeechEngineUpstreamAuthConfig }, optional: true, nullable: false
      # ISO language code used by the speech engine (e.g. 'en')
      field :language, -> { String }, optional: false, nullable: false
      # Time in seconds to wait for the upstream speech engine endpoint to respond before the attempt is abandoned and retried. Must be between 2 and 15 seconds.
      field :cascade_timeout_seconds, -> { Float }, optional: false, nullable: false
      # Arbitrary tags for categorization and filtering
      field :tags, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      field :overrides, -> { ::Elevenlabs::Types::SpeechEngineConversationInitiationClientDataConfig }, optional: false, nullable: false
      field :metadata, -> { ::Elevenlabs::Types::AgentMetadataDbModel }, optional: false, nullable: false
      # The access information of the speech engine for the user
      field :access_info, -> { ::Elevenlabs::Types::ResourceAccessInfo }, optional: true, nullable: false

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

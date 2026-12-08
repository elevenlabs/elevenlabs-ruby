# frozen_string_literal: true

module Elevenlabs
  module Types
    class Voice < ::Elevenlabs::Internal::Types::Model
      # The ID of the voice.
      field :voice_id, -> { String }, optional: false, nullable: false
      # The name of the voice.
      field :name, -> { String }, optional: true, nullable: false
      # List of samples associated with the voice.
      field :samples, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VoiceSample] }, optional: true, nullable: true
      # The category of the voice.
      field :category, -> { ::Elevenlabs::Types::Category }, optional: true, nullable: false
      # Fine-tuning information for the voice.
      field :fine_tuning, -> { ::Elevenlabs::Types::FineTuningResponse }, optional: true, nullable: true
      # Labels associated with the voice.
      field :labels, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # The description of the voice.
      field :description, -> { String }, optional: true, nullable: true
      # The preview URL of the voice.
      field :preview_url, -> { String }, optional: true, nullable: true
      # The tiers the voice is available for.
      field :available_for_tiers, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # The settings of the voice.
      field :settings, -> { ::Elevenlabs::Types::VoiceSettings }, optional: true, nullable: false
      # The sharing information of the voice.
      field :sharing, -> { ::Elevenlabs::Types::VoiceSharingResponse }, optional: true, nullable: true
      # The base model IDs for high-quality voices.
      field :high_quality_base_model_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # The verified languages of the voice.
      field :verified_languages, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VerifiedVoiceLanguageResponseModel] }, optional: true, nullable: true
      # The IDs of collections this voice belongs to.
      field :collection_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # The safety controls of the voice.
      field :safety_control, -> { ::Elevenlabs::Types::VoiceSafetyControl }, optional: true, nullable: true
      # The voice verification of the voice.
      field :voice_verification, -> { ::Elevenlabs::Types::VoiceVerificationResponse }, optional: true, nullable: true
      # The permission on the resource of the voice.
      field :permission_on_resource, -> { String }, optional: true, nullable: true
      # Whether the voice is owned by the user.
      field :is_owner, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Whether the voice is legacy.
      field :is_legacy, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the voice is mixed.
      field :is_mixed, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Timestamp when the voice was marked as favorite in Unix time.
      field :favorited_at_unix, -> { Integer }, optional: true, nullable: true
      # The creation time of the voice in Unix time.
      field :created_at_unix, -> { Integer }, optional: true, nullable: true
      # Whether the voice is bookmarked by the current user. Only relevant for community (library-copied) voices.
      field :is_bookmarked, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # The recording quality of the voice as determined by the review pipeline.
      field :recording_quality, -> { ::Elevenlabs::Types::VoiceRecordingQuality }, optional: true, nullable: true
      # The review pipeline status of the voice.
      field :labelling_status, -> { ::Elevenlabs::Types::VoiceLabellingStatus }, optional: true, nullable: true
      # The reason for the recording quality assessment, as determined by the review pipeline.
      field :recording_quality_reason, -> { String }, optional: true, nullable: true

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

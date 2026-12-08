# frozen_string_literal: true

module Elevenlabs
  module Types
    class FineTuningResponse < ::Elevenlabs::Internal::Types::Model
      # Whether the user is allowed to fine-tune the voice.
      field :is_allowed_to_fine_tune, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The state of the fine-tuning process for each model.
      field :state, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::FineTuningResponseStateValue] }, optional: true, nullable: false
      # List of verification failures in the fine-tuning process.
      field :verification_failures, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # The number of verification attempts in the fine-tuning process.
      field :verification_attempts_count, -> { Integer }, optional: true, nullable: false
      # Whether a manual verification was requested for the fine-tuning process.
      field :manual_verification_requested, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The language of the fine-tuning process.
      field :language, -> { String }, optional: true, nullable: true
      # The progress of the fine-tuning process.
      field :progress, -> { ::Elevenlabs::Internal::Types::Hash[String, Float] }, optional: true, nullable: true
      # The message of the fine-tuning process.
      field :message, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: true
      # The duration of the dataset in seconds.
      field :dataset_duration_seconds, -> { Float }, optional: true, nullable: true
      # The number of verification attempts.
      field :verification_attempts, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VerificationAttemptResponse] }, optional: true, nullable: true
      # List of slice IDs.
      field :slice_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # The manual verification of the fine-tuning process.
      field :manual_verification, -> { ::Elevenlabs::Types::ManualVerificationResponse }, optional: true, nullable: true
      # The maximum number of verification attempts.
      field :max_verification_attempts, -> { Integer }, optional: true, nullable: true
      # The next maximum verification attempts reset time in Unix milliseconds.
      field :next_max_verification_attempts_reset_unix_ms, -> { Integer }, optional: true, nullable: true
      field :finetuning_state, -> { Object }, optional: true, nullable: false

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

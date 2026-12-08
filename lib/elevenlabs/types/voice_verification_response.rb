# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoiceVerificationResponse < ::Elevenlabs::Internal::Types::Model
      # Whether the voice requires verification.
      field :requires_verification, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the voice has been verified.
      field :is_verified, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # List of verification failures.
      field :verification_failures, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # The number of verification attempts.
      field :verification_attempts_count, -> { Integer }, optional: false, nullable: false
      # The language of the voice.
      field :language, -> { String }, optional: true, nullable: true
      # Number of times a verification was attempted.
      field :verification_attempts, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VerificationAttemptResponse] }, optional: true, nullable: true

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

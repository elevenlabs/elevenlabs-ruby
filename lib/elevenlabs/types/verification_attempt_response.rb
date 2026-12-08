# frozen_string_literal: true

module Elevenlabs
  module Types
    class VerificationAttemptResponse < ::Elevenlabs::Internal::Types::Model
      # The text of the verification attempt.
      field :text, -> { String }, optional: false, nullable: false
      # The date of the verification attempt in Unix time.
      field :date_unix, -> { Integer }, optional: false, nullable: false
      # Whether the verification attempt was accepted.
      field :accepted, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The similarity of the verification attempt.
      field :similarity, -> { Float }, optional: false, nullable: false
      # The Levenshtein distance of the verification attempt.
      field :levenshtein_distance, -> { Float }, optional: false, nullable: false
      # The recording of the verification attempt.
      field :recording, -> { ::Elevenlabs::Types::RecordingResponse }, optional: true, nullable: true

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

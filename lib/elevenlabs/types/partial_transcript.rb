# frozen_string_literal: true

module Elevenlabs
  module Types
    class PartialTranscript < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::PartialTranscriptMessageType }, optional: true, nullable: false
      # Zero-based audio channel index, present on multichannel sessions.
      field :channel_index, -> { Integer }, optional: true, nullable: true
      field :text, -> { String }, optional: false, nullable: false
      # Probability that the speaker has finished their turn. Only sent for models that predict turns.
      field :turn_probability, -> { Float }, optional: true, nullable: true
      # The language of the speech so far in the current turn. Only present when include_language_detection is true, and then always present: null until the text is long enough to tell and the same language has been seen on consecutive partials. The committed transcript's language_code is authoritative.
      field :language_code, -> { String }, optional: true, nullable: true
      # Draft words with speaker IDs when diarize is enabled. Speaker IDs and timestamps may change as more audio is received.
      field :words, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::PartialTranscriptWordsItem] }, optional: true, nullable: true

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # With diarize, a committed transcript's words with their final speakers, sent after
    # its committed_transcript (which never waits for them), in commit order.
    class DiarizedTranscript < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::DiarizedTranscriptMessageType }, optional: true, nullable: false
      # Zero-based audio channel index, present on multichannel sessions.
      field :channel_index, -> { Integer }, optional: true, nullable: true
      # The segment_index of the committed_transcript the words are of.
      field :segment_index, -> { Integer }, optional: false, nullable: false
      # The committed transcript text the words are of.
      field :text, -> { String }, optional: false, nullable: false
      # The words, as in batch diarization, each with its speaker_id, null where the speaker could not be identified.
      field :words, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DiarizedTranscriptWordsItem] }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class CommittedTranscript < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::CommittedTranscriptMessageType }, optional: true, nullable: false
      # Zero-based audio channel index, present on multichannel sessions.
      field :channel_index, -> { Integer }, optional: true, nullable: true
      field :text, -> { String }, optional: false, nullable: false
      # Zero-based commit index when diarize is enabled. Matches the segment_index in the corresponding diarized_transcript.
      field :segment_index, -> { Integer }, optional: true, nullable: true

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

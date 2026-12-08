# frozen_string_literal: true

module Elevenlabs
  module Types
    # With diarize, two speaker_ids turned out to be one person: every earlier use of
    # from_speaker_id, in partial or diarized transcripts, is to_speaker_id. Ids are never
    # reused; merges chain, so apply them in the order received.
    class SpeakersMerged < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::SpeakersMergedMessageType }, optional: true, nullable: false
      # Zero-based audio channel index, present on multichannel sessions.
      field :channel_index, -> { Integer }, optional: true, nullable: true
      field :from_speaker_id, -> { String }, optional: false, nullable: false
      field :to_speaker_id, -> { String }, optional: false, nullable: false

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

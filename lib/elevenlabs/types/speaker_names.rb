# frozen_string_literal: true

module Elevenlabs
  module Types
    # With infer_speaker_names, the names inferred so far for diarized speakers, keyed
    # by speaker_id. Sent in full each time a speaker is named or a merge changes the
    # names.
    class SpeakerNames < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::SpeakerNamesMessageType }, optional: true, nullable: false
      # Zero-based audio channel index, present on multichannel sessions.
      field :channel_index, -> { Integer }, optional: true, nullable: true
      field :speaker_names, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: false, nullable: false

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

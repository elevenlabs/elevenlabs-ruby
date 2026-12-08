# frozen_string_literal: true

module Elevenlabs
  module Types
    # Chunk-level detail of the transcription with timing information.
    class SpeechToTextChunkResponseModel < ::Elevenlabs::Internal::Types::Model
      # The detected language code (e.g. 'eng' for English).
      field :language_code, -> { String }, optional: false, nullable: false
      # The confidence score of the language detection (0 to 1).
      field :language_probability, -> { Float }, optional: false, nullable: false
      # The raw text of the transcription.
      field :text, -> { String }, optional: false, nullable: false
      # List of words with their timing information.
      field :words, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SpeechToTextWordResponseModel] }, optional: false, nullable: false
      # The channel index this transcript belongs to (for multichannel audio).
      field :channel_index, -> { Integer }, optional: true, nullable: true
      # Requested additional formats of the transcript.
      field :additional_formats, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AdditionalFormatResponseModel] }, optional: true, nullable: true
      # The transcription ID of the response.
      field :transcription_id, -> { String }, optional: true, nullable: true
      # List of detected entities with their text, type, and character positions in the transcript.
      field :entities, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DetectedEntity] }, optional: true, nullable: true
      # The duration of the audio that was transcribed in seconds.
      field :audio_duration_secs, -> { Float }, optional: true, nullable: true
      # Result of the optional transcript edit: the edited text, or an error if it could not be produced. Absent when no edit was requested. On success, both `text` and `edited_text` hold the edited transcript; compare them with the top-level `text` to see what changed.
      field :edited_transcript, -> { ::Elevenlabs::Types::SpeechToTextChunkResponseModelEditedTranscript }, optional: true, nullable: true
      # Names inferred for diarized speakers, keyed by speaker_id. Only set when infer_speaker_names is true. If several speakers get the same name, later ones get a ' (2)', ' (3)', ... suffix.
      field :speaker_names, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: true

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

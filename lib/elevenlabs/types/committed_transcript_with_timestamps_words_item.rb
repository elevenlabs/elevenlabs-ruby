# frozen_string_literal: true

module Elevenlabs
  module Types
    # Word-level detail of the transcription with timing information.
    class CommittedTranscriptWithTimestampsWordsItem < ::Elevenlabs::Internal::Types::Model
      # The word or sound that was transcribed.
      field :text, -> { String }, optional: false, nullable: false
      # The start time of the word or sound in seconds.
      field :start, -> { Float }, optional: true, nullable: true
      # The end time of the word or sound in seconds.
      field :end_, -> { Float }, optional: true, nullable: true, api_name: 'end'
      # The type of the word or sound. 'audio_event' is used for non-word sounds like laughter or footsteps.
      field :type, -> { ::Elevenlabs::Types::SpeechToTextWordResponseModelType }, optional: false, nullable: false
      # Unique identifier for the speaker of this word.
      field :speaker_id, -> { String }, optional: true, nullable: true
      # The log of the probability with which this word was predicted. Logprobs are in range [-infinity, 0], higher logprobs indicate a higher confidence the model has in its predictions.
      field :logprob, -> { Float }, optional: false, nullable: false
      # The characters that make up the word and their timing information.
      field :characters, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::CommittedTranscriptWithTimestampsWordsItemCharactersItem] }, optional: true, nullable: true
      # The channel this word was spoken on (for multichannel audio). Null for single-channel transcriptions.
      field :channel_index, -> { Integer }, optional: true, nullable: true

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

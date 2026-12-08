# frozen_string_literal: true

module Elevenlabs
  module Types
    # Response model for multichannel speech-to-text transcription.
    class MultichannelSpeechToTextResponseModel < ::Elevenlabs::Internal::Types::Model
      # List of transcripts, one for each audio channel. Each transcript contains the text and word-level details for its respective channel.
      field :transcripts, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SpeechToTextChunkResponseModel] }, optional: false, nullable: false
      # The transcription ID of the response.
      field :transcription_id, -> { String }, optional: true, nullable: true
      # The duration of the audio that was transcribed across all channels in seconds.
      field :audio_duration_secs, -> { Float }, optional: true, nullable: true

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

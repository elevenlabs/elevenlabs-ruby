# frozen_string_literal: true

module Elevenlabs
  module Types
    # Response model for structured music generation endpoint
    class DetailedMusicResponse < ::Elevenlabs::Internal::Types::Model
      # The composition plan used to generate the song
      field :composition_plan, -> { ::Elevenlabs::Types::DetailedMusicResponseCompositionPlan }, optional: false, nullable: false
      field :song_metadata, -> { ::Elevenlabs::Types::SongMetadata }, optional: false, nullable: false
      # The timestamps of the words in the generated song
      field :words_timestamps, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::WordTimestamp] }, optional: false, nullable: true
      # A low-resolution waveform of the generated song, for showing a preview of it. Holds 4 values per second of audio, from -1000 to 1000. Stereo is mixed down to a single channel. Only present if `with_waveform_visual` was True in the request body.
      field :waveform_visual, -> { ::Elevenlabs::Internal::Types::Array[Integer] }, optional: true, nullable: true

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

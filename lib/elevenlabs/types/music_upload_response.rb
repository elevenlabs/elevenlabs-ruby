# frozen_string_literal: true

module Elevenlabs
  module Types
    # Response model for music upload endpoint.
    class MusicUploadResponse < ::Elevenlabs::Internal::Types::Model
      # Unique identifier for the uploaded song
      field :song_id, -> { String }, optional: false, nullable: false
      # The composition plan extracted from the uploaded song. Only present if `extract_composition_plan` was provided in the request body.
      field :composition_plan, -> { ::Elevenlabs::Types::MusicUploadResponseCompositionPlan }, optional: true, nullable: true
      # Word-level timestamps transcribed from the uploaded song. Only present if `with_timestamps` was True in the request body
      field :words_timestamps, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::WordTimestamp] }, optional: true, nullable: true
      # A low-resolution waveform of the uploaded song, for showing a preview of it. Holds 4 values per second of audio, from -1000 to 1000. Stereo is mixed down to a single channel. Only present if `with_waveform_visual` was True in the request body.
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

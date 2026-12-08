# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Transcripts
      module Types
        class GetTranscriptsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the dubbing project.
          field :dubbing_id, -> { String }, optional: false, nullable: false

          # ISO-693 language code to retrieve the transcript for. Use 'source' to fetch the transcript of the original media.
          field :language_code, -> { String }, optional: false, nullable: false

          # Format to return transcript in. For subtitles use either 'srt' or 'webvtt', and for a full transcript use 'json'. The 'json' format is not yet supported for Dubbing Studio.
          field :format_type, -> { ::Elevenlabs::Dubbing::Transcripts::Types::GetTranscriptsRequestFormatType }, optional: false, nullable: false
        end
      end
    end
  end
end

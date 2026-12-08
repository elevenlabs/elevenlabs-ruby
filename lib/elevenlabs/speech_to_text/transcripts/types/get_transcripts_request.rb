# frozen_string_literal: true

module Elevenlabs
  module SpeechToText
    module Transcripts
      module Types
        class GetTranscriptsRequest < ::Elevenlabs::Internal::Types::Model
          # The unique ID of the transcript to retrieve
          field :transcription_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

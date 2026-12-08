# frozen_string_literal: true

module Elevenlabs
  module SpeechToText
    module Transcripts
      module Types
        class DeleteTranscriptsRequest < ::Elevenlabs::Internal::Types::Model
          # The unique ID of the transcript to delete
          field :transcription_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

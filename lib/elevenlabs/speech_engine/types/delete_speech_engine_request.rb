# frozen_string_literal: true

module Elevenlabs
  module SpeechEngine
    module Types
      class DeleteSpeechEngineRequest < ::Elevenlabs::Internal::Types::Model
        # The speech engine ID (accepts seng_ or agent_ prefix)
        field :speech_engine_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end

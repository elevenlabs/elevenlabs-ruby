# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Samples
      module Audio
        module Types
          class GetAudioRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
            field :voice_id, -> { String }, optional: false, nullable: false

            # ID of the sample to be used. You can use the [Get voices](/docs/api-reference/voices/get) endpoint list all the available samples for a voice.
            field :sample_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Pvc
      module Samples
        module Speakers
          module Audio
            module Types
              class GetAudioRequest < ::Elevenlabs::Internal::Types::Model
                # Voice ID to be used, you can use https://api.elevenlabs.io/v1/voices to list all the available voices.
                field :voice_id, -> { String }, optional: false, nullable: false

                # Sample ID to be used
                field :sample_id, -> { String }, optional: false, nullable: false

                # Speaker ID to be used, you can use GET https://api.elevenlabs.io/v1/voices/{voice_id}/samples/{sample_id}/speakers to list all the available speakers for a sample.
                field :speaker_id, -> { String }, optional: false, nullable: false
              end
            end
          end
        end
      end
    end
  end
end

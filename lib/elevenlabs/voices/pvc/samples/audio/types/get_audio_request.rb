# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Pvc
      module Samples
        module Audio
          module Types
            class GetAudioRequest < ::Elevenlabs::Internal::Types::Model
              # Voice ID to be used, you can use https://api.elevenlabs.io/v1/voices to list all the available voices.
              field :voice_id, -> { String }, optional: false, nullable: false

              # Sample ID to be used
              field :sample_id, -> { String }, optional: false, nullable: false

              # If set will remove background noise for voice samples using our audio isolation model. If the samples do not include background noise, it can make the quality worse.
              field :remove_background_noise, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
            end
          end
        end
      end
    end
  end
end

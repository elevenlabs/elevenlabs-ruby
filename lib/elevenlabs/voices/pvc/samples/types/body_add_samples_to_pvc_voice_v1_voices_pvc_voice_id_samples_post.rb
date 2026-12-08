# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Pvc
      module Samples
        module Types
          class BodyAddSamplesToPvcVoiceV1VoicesPvcVoiceIDSamplesPost < ::Elevenlabs::Internal::Types::Model
            # Voice ID to be used, you can use https://api.elevenlabs.io/v1/voices to list all the available voices.
            field :voice_id, -> { String }, optional: false, nullable: false
            # Audio files used to create the voice.
            field :files, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
            # If set will remove background noise for voice samples using our audio isolation model. If the samples do not include background noise, it can make the quality worse.
            field :remove_background_noise, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
    end
  end
end

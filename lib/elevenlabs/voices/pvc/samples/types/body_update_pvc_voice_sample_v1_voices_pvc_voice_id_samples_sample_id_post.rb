# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Pvc
      module Samples
        module Types
          class BodyUpdatePvcVoiceSampleV1VoicesPvcVoiceIDSamplesSampleIDPost < ::Elevenlabs::Internal::Types::Model
            # Voice ID to be used, you can use https://api.elevenlabs.io/v1/voices to list all the available voices.
            field :voice_id, -> { String }, optional: false, nullable: false
            # Sample ID to be used
            field :sample_id, -> { String }, optional: false, nullable: false
            # If set will remove background noise for voice samples using our audio isolation model. If the samples do not include background noise, it can make the quality worse.
            field :remove_background_noise, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
            # Speaker IDs to be used for PVC training. Make sure you send all the speaker IDs you want to use for PVC training in one request because the last request will override the previous ones.
            field :selected_speaker_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
            # The start time of the audio to be used for PVC training. Time should be in milliseconds
            field :trim_start_time, -> { Integer }, optional: true, nullable: true
            # The end time of the audio to be used for PVC training. Time should be in milliseconds
            field :trim_end_time, -> { Integer }, optional: true, nullable: true
            # The name of the audio file to be used for PVC training.
            field :file_name, -> { String }, optional: true, nullable: true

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

# frozen_string_literal: true

module Elevenlabs
  module SpeechToSpeech
    module Types
      class SpeechToSpeechRequest < ::Elevenlabs::Internal::Types::Model
        # ID of the voice to be used. Use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
        field :voice_id, -> { String }, optional: false, nullable: false
        # When enable_logging is set to false zero retention mode will be used for the request. This will mean history features are unavailable for this request, including request stitching. Zero retention mode may only be used by enterprise customers.
        field :enable_logging, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # You can turn on latency optimizations at some cost of quality. The best possible final latency varies by model. Possible values:
        # 0 - default mode (no latency optimizations)
        # 1 - normal latency optimizations (about 50% of possible latency improvement of option 3)
        # 2 - strong latency optimizations (about 75% of possible latency improvement of option 3)
        # 3 - max latency optimizations
        # 4 - max latency optimizations, but also with text normalizer turned off for even more latency savings (best latency, but can mispronounce eg numbers and dates).
        #
        # Defaults to None.
        field :optimize_streaming_latency, -> { Integer }, optional: true, nullable: true
        # Output format of the generated audio. Formatted as codec_sample_rate_bitrate. So an mp3 with 22.05kHz sample rate at 32kbs is represented as mp3_22050_32. MP3 with 192kbps bitrate requires you to be subscribed to Creator tier or above. PCM and WAV formats with 44.1kHz sample rate requires you to be subscribed to Pro tier or above. Note that the μ-law format (sometimes written mu-law, often approximated as u-law) is commonly used for Twilio audio inputs.
        field :output_format, -> { ::Elevenlabs::SpeechToSpeech::Types::ConvertSpeechToSpeechRequestOutputFormat }, optional: true, nullable: true
        # The audio file which holds the content and emotion that will control the generated speech.
        field :audio, -> { String }, optional: false, nullable: false
        # Identifier of the model that will be used, you can query them using GET /v1/models. The model needs to have support for speech to speech, you can check this using the can_do_voice_conversion property.
        field :model_id, -> { String }, optional: true, nullable: false
        # Voice settings overriding stored settings for the given voice. They are applied only on the given request. Needs to be send as a JSON encoded string.
        field :voice_settings, -> { String }, optional: true, nullable: true
        # If specified, our system will make a best effort to sample deterministically, such that repeated requests with the same seed and parameters should return the same result. Determinism is not guaranteed. Must be integer between 0 and 4294967295.
        field :seed, -> { Integer }, optional: true, nullable: true
        # If set, will remove the background noise from your audio input using our audio isolation model. Only applies to Voice Changer.
        field :remove_background_noise, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # The format of input audio. Options are 'pcm_s16le_16' or 'other' For `pcm_s16le_16`, the input audio must be 16-bit PCM at a 16kHz sample rate, single channel (mono), and little-endian byte order. Latency will be lower than with passing an encoded waveform.
        field :file_format, -> { ::Elevenlabs::SpeechToSpeech::Types::SpeechToSpeechRequestFileFormat }, optional: true, nullable: true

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

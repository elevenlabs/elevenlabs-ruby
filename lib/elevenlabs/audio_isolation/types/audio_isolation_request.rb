# frozen_string_literal: true

module Elevenlabs
  module AudioIsolation
    module Types
      class AudioIsolationRequest < ::Elevenlabs::Internal::Types::Model
        # The audio file from which vocals/speech will be isolated from.
        field :audio, -> { String }, optional: false, nullable: false
        # The format of input audio. Options are 'pcm_s16le_16' or 'other' For `pcm_s16le_16`, the input audio must be 16-bit PCM at a 16kHz sample rate, single channel (mono), and little-endian byte order. Latency will be lower than with passing an encoded waveform.
        field :file_format, -> { ::Elevenlabs::AudioIsolation::Types::AudioIsolationRequestFileFormat }, optional: true, nullable: true
        # Optional preview image base64 for tracking this generation.
        field :preview_b64, -> { String }, optional: true, nullable: true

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

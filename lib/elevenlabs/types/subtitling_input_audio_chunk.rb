# frozen_string_literal: true

module Elevenlabs
  module Types
    class SubtitlingInputAudioChunk < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::SubtitlingInputAudioChunkMessageType }, optional: false, nullable: false
      # Base64-encoded audio data. Recommended chunk size is around 100 ms of audio.
      field :audio_base64, -> { String }, optional: false, nullable: false, api_name: 'audio_base_64'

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

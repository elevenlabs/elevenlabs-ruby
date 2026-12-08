# frozen_string_literal: true

module Elevenlabs
  module Types
    class UserAudioChunk < ::Elevenlabs::Internal::Types::Model
      # Base64-encoded audio data from the user's microphone.
      field :user_audio_chunk, -> { String }, optional: false, nullable: false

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

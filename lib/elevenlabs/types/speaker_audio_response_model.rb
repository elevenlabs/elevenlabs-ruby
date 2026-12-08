# frozen_string_literal: true

module Elevenlabs
  module Types
    class SpeakerAudioResponseModel < ::Elevenlabs::Internal::Types::Model
      # The base64 encoded audio.
      field :audio_base64, -> { String }, optional: false, nullable: false, api_name: 'audio_base_64'
      # The media type of the audio.
      field :media_type, -> { String }, optional: false, nullable: false
      # The duration of the audio in seconds.
      field :duration_secs, -> { Float }, optional: false, nullable: false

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

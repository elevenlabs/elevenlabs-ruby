# frozen_string_literal: true

module Elevenlabs
  module Types
    class SpeakerResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the speaker.
      field :speaker_id, -> { String }, optional: false, nullable: false
      # The duration of the speaker segment in seconds.
      field :duration_secs, -> { Float }, optional: false, nullable: false
      # The utterances of the speaker.
      field :utterances, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::UtteranceResponseModel] }, optional: true, nullable: true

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

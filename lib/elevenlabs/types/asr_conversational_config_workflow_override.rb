# frozen_string_literal: true

module Elevenlabs
  module Types
    class AsrConversationalConfigWorkflowOverride < ::Elevenlabs::Internal::Types::Model
      # The quality of the transcription
      field :quality, -> { ::Elevenlabs::Types::AsrQuality }, optional: true, nullable: false
      # The provider of the transcription service
      field :provider, -> { ::Elevenlabs::Types::AsrProvider }, optional: true, nullable: false
      # The format of the audio to be transcribed
      field :user_input_audio_format, -> { ::Elevenlabs::Types::AsrInputFormat }, optional: true, nullable: false
      # Keywords to boost prediction probability for
      field :keywords, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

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

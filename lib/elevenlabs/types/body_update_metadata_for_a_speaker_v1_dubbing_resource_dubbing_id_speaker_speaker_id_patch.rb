# frozen_string_literal: true

module Elevenlabs
  module Types
    class BodyUpdateMetadataForASpeakerV1DubbingResourceDubbingIDSpeakerSpeakerIDPatch < ::Elevenlabs::Internal::Types::Model
      # Name to attribute to this speaker.
      field :speaker_name, -> { String }, optional: true, nullable: true
      # Either the identifier of a voice from the ElevenLabs voice library, or one of ['track-clone', 'clip-clone'].
      field :voice_id, -> { String }, optional: true, nullable: true
      # For models that support it, the voice similarity value to use. This will default to 0.65, with a valid range of [0.0, 1.0].
      field :voice_stability, -> { Float }, optional: true, nullable: true
      # For models that support it, the voice similarity value to use. This will default to 1.0, with a valid range of [0.0, 1.0].
      field :voice_similarity, -> { Float }, optional: true, nullable: true
      # For models that support it, the voice style value to use. This will default to 1.0, with a valid range of [0.0, 1.0].
      field :voice_style, -> { Float }, optional: true, nullable: true
      # Languages to apply these changes to. If empty, will apply to all languages.
      field :languages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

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

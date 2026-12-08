# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Types
      class BodyAddSharedVoiceV1VoicesAddPublicUserIDVoiceIDPost < ::Elevenlabs::Internal::Types::Model
        # Public user ID used to publicly identify ElevenLabs users.
        field :public_user_id, -> { String }, optional: false, nullable: false
        # ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
        field :voice_id, -> { String }, optional: false, nullable: false
        # The name that identifies this voice. This will be displayed in the dropdown of the website.
        field :new_name, -> { String }, optional: false, nullable: false
        field :bookmarked, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Settings
      module Types
        class UpdateSettingsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
          field :voice_id, -> { String }, optional: false, nullable: false

          field :body, -> { ::Elevenlabs::Types::VoiceSettings }, optional: false, nullable: false
        end
      end
    end
  end
end

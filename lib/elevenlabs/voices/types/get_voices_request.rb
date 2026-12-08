# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Types
      class GetVoicesRequest < ::Elevenlabs::Internal::Types::Model
        # ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
        field :voice_id, -> { String }, optional: false, nullable: false

        # This parameter is now deprecated. It is ignored and will be removed in a future version.
        field :with_settings, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      end
    end
  end
end

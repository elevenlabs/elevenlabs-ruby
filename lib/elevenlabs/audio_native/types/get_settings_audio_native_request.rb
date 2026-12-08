# frozen_string_literal: true

module Elevenlabs
  module AudioNative
    module Types
      class GetSettingsAudioNativeRequest < ::Elevenlabs::Internal::Types::Model
        # The ID of the Studio project.
        field :project_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end

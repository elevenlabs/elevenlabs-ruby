# frozen_string_literal: true

module Elevenlabs
  module Lipsync
    module Types
      class GetLipsyncRequest < ::Elevenlabs::Internal::Types::Model
        # Identifier of the lipsync job to fetch.
        field :lipsync_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Lipsync
    module Types
      class DeleteLipsyncRequest < ::Elevenlabs::Internal::Types::Model
        # Identifier of the lipsync job to delete.
        field :lipsync_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end

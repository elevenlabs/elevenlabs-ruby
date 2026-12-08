# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Accents
      module Types
        class GetAccentsRequest < ::Elevenlabs::Internal::Types::Model
          # If provided, only accents for this language code are returned.
          field :language, -> { String }, optional: true, nullable: true

          # If provided, returns the accents available for this model. Defaults to the most complete accent list when omitted.
          field :model_id, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

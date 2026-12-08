# frozen_string_literal: true

module Elevenlabs
  module AudioIsolation
    module Types
      class ListAudioIsolationRequest < ::Elevenlabs::Internal::Types::Model
        # How many history items to return at maximum. Defaults to 100.
        field :page_size, -> { Integer }, optional: true, nullable: true

        # Page number for search pagination (1-based). Only used when search is provided.
        field :page, -> { Integer }, optional: true, nullable: true

        # Optional search term used for filtering audio isolation history (title/text).
        field :search, -> { String }, optional: true, nullable: true
      end
    end
  end
end

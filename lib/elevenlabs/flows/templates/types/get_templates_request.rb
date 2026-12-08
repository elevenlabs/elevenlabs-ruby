# frozen_string_literal: true

module Elevenlabs
  module Flows
    module Templates
      module Types
        class GetTemplatesRequest < ::Elevenlabs::Internal::Types::Model
          # The ID of the template, as shown in the ElevenLabs app or by `GET /v1/flows/templates`.
          field :template_id, -> { String }, optional: false, nullable: false

          # How many of each template's published versions to return, newest first. `has_more_versions` tells you when a template has more.
          field :versions_per_template, -> { Integer }, optional: true, nullable: true
        end
      end
    end
  end
end

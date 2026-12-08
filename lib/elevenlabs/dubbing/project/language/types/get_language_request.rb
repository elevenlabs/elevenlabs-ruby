# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Project
      module Language
        module Types
          class GetLanguageRequest < ::Elevenlabs::Internal::Types::Model
            # Identifier of the parent dubbing project.
            field :project_id, -> { String }, optional: false, nullable: false

            # Identifier of the language target to fetch.
            field :language_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

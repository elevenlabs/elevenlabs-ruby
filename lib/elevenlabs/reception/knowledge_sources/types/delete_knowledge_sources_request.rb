# frozen_string_literal: true

module Elevenlabs
  module Reception
    module KnowledgeSources
      module Types
        class DeleteKnowledgeSourcesRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the knowledge source. Returned when you add one; list them with `GET /v1/reception/knowledge-sources`.
          field :source_id, -> { String }, optional: false, nullable: false

          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
        end
      end
    end
  end
end

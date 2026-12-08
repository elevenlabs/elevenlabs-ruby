# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Documents
        module Types
          class GetChunkingOverrideDocumentsRequest < ::Elevenlabs::Internal::Types::Model
            # The id of a document from the knowledge base. This is returned on document addition.
            field :documentation_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Types
      class DeleteDocumentRagIndexAgentsRequest < ::Elevenlabs::Internal::Types::Model
        # The id of a document from the knowledge base. This is returned on document addition.
        field :documentation_id, -> { String }, optional: false, nullable: false

        # The id of RAG index of document from the knowledge base.
        field :rag_index_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end

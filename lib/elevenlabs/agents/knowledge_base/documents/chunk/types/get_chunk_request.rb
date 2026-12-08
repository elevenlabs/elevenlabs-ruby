# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Documents
        module Chunk
          module Types
            class GetChunkRequest < ::Elevenlabs::Internal::Types::Model
              # The id of a document from the knowledge base. This is returned on document addition.
              field :documentation_id, -> { String }, optional: false, nullable: false

              # The id of a document RAG chunk from the knowledge base.
              field :chunk_id, -> { String }, optional: false, nullable: false

              # The embedding model used to retrieve the chunk.
              field :embedding_model, -> { ::Elevenlabs::Types::EmbeddingModelEnum }, optional: true, nullable: true
            end
          end
        end
      end
    end
  end
end

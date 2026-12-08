# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Documents
        module Chunks
          module Types
            class ListChunksRequest < ::Elevenlabs::Internal::Types::Model
              # The id of a document from the knowledge base. This is returned on document addition.
              field :documentation_id, -> { String }, optional: false, nullable: false

              # The embedding model used to retrieve the chunk.
              field :embedding_model, -> { ::Elevenlabs::Types::EmbeddingModelEnum }, optional: false, nullable: false

              # How many documents to return at maximum. Can not exceed 100, defaults to 30.
              field :page_size, -> { Integer }, optional: true, nullable: true

              # Used for fetching next page. Cursor is returned in the response.
              field :cursor, -> { String }, optional: true, nullable: true
            end
          end
        end
      end
    end
  end
end

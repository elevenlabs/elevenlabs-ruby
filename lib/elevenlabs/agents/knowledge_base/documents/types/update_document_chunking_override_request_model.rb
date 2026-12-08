# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Documents
        module Types
          class UpdateDocumentChunkingOverrideRequestModel < ::Elevenlabs::Internal::Types::Model
            # The id of a document from the knowledge base. This is returned on document addition.
            field :documentation_id, -> { String }, optional: false, nullable: false
            # RAG chunking override for a document or folder. Null clears the override so ancestors and embedding model defaults apply.
            field :chunking_override, -> { ::Elevenlabs::Types::ChunkingOverrideRequestModel }, optional: false, nullable: true

            def self.load(str)
              coerce(::JSON.parse(str, symbolize_names: true))
            end

            def self.dump(value)
              coerced = coerce(value)
              ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
            end
          end
        end
      end
    end
  end
end

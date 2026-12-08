# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Documents
        module Types
          class BodyMoveEntityToFolderV1ConvaiKnowledgeBaseDocumentIDMovePost < ::Elevenlabs::Internal::Types::Model
            # The id of a document from the knowledge base. This is returned on document addition.
            field :document_id, -> { String }, optional: false, nullable: false
            # The folder to move the entities to. If not set, the entities will be moved to the root folder.
            field :move_to, -> { String }, optional: true, nullable: true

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

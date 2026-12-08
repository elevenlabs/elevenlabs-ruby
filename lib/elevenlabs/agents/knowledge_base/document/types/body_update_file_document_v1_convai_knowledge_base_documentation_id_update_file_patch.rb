# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Document
        module Types
          class BodyUpdateFileDocumentV1ConvaiKnowledgeBaseDocumentationIDUpdateFilePatch < ::Elevenlabs::Internal::Types::Model
            # The id of a document from the knowledge base. This is returned on document addition.
            field :documentation_id, -> { String }, optional: false, nullable: false
            # Documentation that the agent will have access to in order to interact with users.
            field :file, -> { String }, optional: false, nullable: false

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

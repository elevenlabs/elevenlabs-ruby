# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Documents
        module Types
          class BodyGetDependentAgentsForMultipleDocumentsV1ConvaiKnowledgeBaseDependentAgentsPost < ::Elevenlabs::Internal::Types::Model
            # Type of dependent agents to return.
            field :dependent_type, -> { ::Elevenlabs::Types::KnowledgeBaseDependentType }, optional: true, nullable: true
            # How many documents to return at maximum. Can not exceed 100, defaults to 30.
            field :page_size, -> { Integer }, optional: true, nullable: true
            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true
            # The ids of documents or folders from the knowledge base.
            field :document_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false

            def validate!
              ::Elevenlabs::Validator.validate_array!(document_ids, 'document_ids', min_items: 1, max_items: 20, unique_items: true)
            end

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

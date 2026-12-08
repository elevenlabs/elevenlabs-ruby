# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Types
        class SearchKnowledgeBaseRequest < ::Elevenlabs::Internal::Types::Model
          # The search query text
          field :query, -> { String }, optional: false, nullable: false

          # How many documents to return at maximum. Can not exceed 100, defaults to 30.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # If present, the endpoint will return only documents of the given types.
          field :types, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::KnowledgeBaseDocumentType] }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

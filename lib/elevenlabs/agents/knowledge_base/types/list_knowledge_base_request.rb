# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Types
        class ListKnowledgeBaseRequest < ::Elevenlabs::Internal::Types::Model
          # How many documents to return at maximum. Can not exceed 100, defaults to 30.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # If specified, the endpoint returns only such knowledge base documents whose names start with this string.
          field :search, -> { String }, optional: true, nullable: true

          # If set to true, the endpoint will return only documents owned by you (and not shared from somebody else). Deprecated: use created_by_user_id instead.
          field :show_only_owned_documents, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Filter documents by creator user ID. When set, only documents created by this user are returned. Takes precedence over show_only_owned_documents. Use '@me' to refer to the authenticated user.
          field :created_by_user_id, -> { String }, optional: true, nullable: true

          # If present, the endpoint will return only documents of the given types.
          field :types, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::KnowledgeBaseDocumentType] }, optional: true, nullable: true

          # If set, the endpoint will return only documents that are direct children of the given folder.
          field :parent_folder_id, -> { String }, optional: true, nullable: true

          # If set, the endpoint will return only documents that are descendants of the given folder.
          field :ancestor_folder_id, -> { String }, optional: true, nullable: true

          # Whether folders should be returned first in the list of documents.
          field :folders_first, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # The direction to sort the results
          field :sort_direction, -> { ::Elevenlabs::Types::SortDirection }, optional: true, nullable: true

          # The field to sort the results by
          field :sort_by, -> { ::Elevenlabs::Types::KnowledgeBaseSortBy }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

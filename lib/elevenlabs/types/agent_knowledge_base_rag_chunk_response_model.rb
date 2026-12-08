# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentKnowledgeBaseRagChunkResponseModel < ::Elevenlabs::Internal::Types::Model
      # ID of the source knowledge base document.
      field :document_id, -> { String }, optional: false, nullable: false
      # Name of the source knowledge base document.
      field :document_name, -> { String }, optional: false, nullable: false
      # Tracked source URL for URL documents, or null for other document types.
      field :source_url, -> { String }, optional: false, nullable: true
      # ID of the retrieved chunk.
      field :chunk_id, -> { String }, optional: false, nullable: false
      # Text content of the retrieved chunk.
      field :text, -> { String }, optional: false, nullable: false
      # Similarity distance when exposed by the retrieval strategy.
      field :vector_distance, -> { Float }, optional: false, nullable: true
      # Canonical representation of a knowledge base document's stored content.
      #
      # HTML is the legacy default; documents created before this field existed are
      # interpreted as HTML.
      field :content_format, -> { ::Elevenlabs::Types::ContentFormat }, optional: false, nullable: false
      field :document_type, -> { ::Elevenlabs::Types::KnowledgeBaseDocumentType }, optional: false, nullable: false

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

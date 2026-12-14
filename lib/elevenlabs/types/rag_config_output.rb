# frozen_string_literal: true

module Elevenlabs
  module Types
    class RagConfigOutput < ::Elevenlabs::Internal::Types::Model
      field :enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :embedding_model, -> { ::Elevenlabs::Types::EmbeddingModelEnum }, optional: true, nullable: false
      # Maximum vector distance of retrieved chunks.
      field :max_vector_distance, -> { Float }, optional: true, nullable: false
      # Maximum total length of document chunks retrieved from RAG.
      field :max_documents_length, -> { Integer }, optional: true, nullable: false
      # Maximum number of RAG document chunks to initially retrieve from the vector store. These are then further filtered by vector distance and total length.
      field :max_retrieved_rag_chunks_count, -> { Integer }, optional: true, nullable: false
      # Number of candidates evaluated in ANN vector search. Higher number means better results, but higher latency. Minimum recommended value is 100. If disabled, the default value is used.
      field :num_candidates, -> { Integer }, optional: true, nullable: true
      # Custom prompt for rewriting user queries before RAG retrieval. The conversation history will be automatically appended at the end. If not set, the default prompt will be used.
      field :query_rewrite_prompt_override, -> { String }, optional: true, nullable: true
      # When set, the agent uses the knowledge_base tool instead of the legacy knowledge_base_rag tool. None means the agent is not opted in.
      field :knowledge_base_tool_info, -> { ::Elevenlabs::Types::KnowledgeBaseToolInfo }, optional: true, nullable: false
      # When true, knowledge base content keeps its markdown links, and retrieved chunks from URL-sourced documents are annotated with the canonical page URL so the agent can cite it. When false, markdown links are replaced by their text.
      field :include_source_urls, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(max_retrieved_rag_chunks_count, 'max_retrieved_rag_chunks_count', max: 20)
        ::Elevenlabs::Validator.validate_integer!(num_candidates, 'num_candidates', max: 10_000)
        ::Elevenlabs::Validator.validate_string!(query_rewrite_prompt_override, 'query_rewrite_prompt_override', min_length: 1, max_length: 1000)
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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentKnowledgeBaseRagQueryRequestModel < ::Elevenlabs::Internal::Types::Model
      field :strategy, -> { ::Elevenlabs::Types::SearchStrategy }, optional: true, nullable: false
      # Query to search the knowledge base for. Required for the semantic and keyword strategies.
      field :query, -> { String }, optional: true, nullable: true
      # IDs or names of knowledge base documents or folders. Semantic and keyword search only search these entries; cat reads the single document given; ls lists the single folder given, or the top level of the knowledge base when omitted.
      field :documents, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # When true (the default), retrieval uses the agent's own RAG settings, reproducing exactly what the agent would retrieve. Set to false to retrieve with neutral default RAG settings instead (the agent's embedding model is always kept, since it determines which vector index exists). Useful for auditing the knowledge base independently of how a particular agent is tuned.
      field :use_agent_defaults, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Optional maximum total character length of document chunks returned. Overrides the selected RAG settings for this query only.
      field :max_documents_length, -> { Integer }, optional: true, nullable: true
      # Optional maximum number of document chunks retrieved. Overrides the selected RAG settings for this query only.
      field :max_retrieved_rag_chunks_count, -> { Integer }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(query, 'query', min_length: 1)
        ::Elevenlabs::Validator.validate_array!(documents, 'documents', max_items: 100)
        ::Elevenlabs::Validator.validate_integer!(max_documents_length, 'max_documents_length', max: 50_000)
        ::Elevenlabs::Validator.validate_integer!(max_retrieved_rag_chunks_count, 'max_retrieved_rag_chunks_count', max: 20)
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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentKnowledgeBaseRagQueryResponseModel < ::Elevenlabs::Internal::Types::Model
      field :strategy, -> { ::Elevenlabs::Types::SearchStrategy }, optional: false, nullable: false
      # Raw query used for retrieval (echoes the request query), or null for the cat and ls strategies.
      field :retrieval_query, -> { String }, optional: false, nullable: true
      # Ranked chunks the agent would retrieve with semantic or keyword search, after distance and length filtering. Empty for the cat and ls strategies.
      field :chunks, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AgentKnowledgeBaseRagChunkResponseModel] }, optional: false, nullable: false
      # Document read by the cat strategy, or null when the reference matched no document or another strategy ran.
      field :document, -> { ::Elevenlabs::Types::AgentKnowledgeBaseRagDocumentResponseModel }, optional: true, nullable: false
      # Entries listed by the ls strategy, or null when the reference matched nothing or another strategy ran.
      field :listing, -> { ::Elevenlabs::Types::AgentKnowledgeBaseRagListingResponseModel }, optional: true, nullable: false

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

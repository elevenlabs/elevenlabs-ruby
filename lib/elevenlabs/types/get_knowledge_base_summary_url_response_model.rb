# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetKnowledgeBaseSummaryURLResponseModel < ::Elevenlabs::Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      field :metadata, -> { ::Elevenlabs::Types::KnowledgeBaseDocumentMetadataResponseModel }, optional: false, nullable: false
      field :supported_usages, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DocumentUsageModeEnum] }, optional: false, nullable: false
      field :access_info, -> { ::Elevenlabs::Types::ResourceAccessInfo }, optional: false, nullable: false
      # The ID of the parent folder, or null if the document is at the root level.
      field :folder_parent_id, -> { String }, optional: true, nullable: true
      # Per-entity RAG chunking override. Null means inherit from ancestors or the embedding model default.
      field :chunking_override, -> { ::Elevenlabs::Types::ChunkingOverride }, optional: true, nullable: true
      # The folder path segments leading to this entity, from root to parent folder.
      field :folder_path, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::KnowledgeBaseFolderPathSegmentSummaryResponseModel] }, optional: true, nullable: false
      # This field is deprecated, always empty, and will be removed in the future. Use the separate endpoint to get dependent agents instead.
      field :dependent_agents, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::GetKnowledgeBaseSummaryURLResponseModelDependentAgentsItem] }, optional: false, nullable: false
      field :type, -> { ::Elevenlabs::Types::GetKnowledgeBaseSummaryURLResponseModelType }, optional: false, nullable: false
      field :url, -> { String }, optional: false, nullable: false
      field :auto_sync_info, -> { ::Elevenlabs::Types::AutoSyncInfo }, optional: true, nullable: true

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

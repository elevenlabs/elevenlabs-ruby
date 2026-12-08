# frozen_string_literal: true

module Elevenlabs
  module Types
    class UpdateDocumentChunkingOverrideResponseModel < ::Elevenlabs::Internal::Types::Model
      # ID of the document or folder whose chunking override was updated.
      field :id, -> { String }, optional: false, nullable: false
      # The resulting chunking override. Null means the entity inherits from ancestors or the embedding model default.
      field :chunking_override, -> { ::Elevenlabs::Types::ChunkingOverride }, optional: false, nullable: false
      # Whether the effective configuration changed and background reindexing was queued.
      field :reindex_queued, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

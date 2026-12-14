# frozen_string_literal: true

module Elevenlabs
  module Types
    class KnowledgeBaseChunkEntry < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::KnowledgeBaseChunkEntryType }, optional: false, nullable: false
      field :document_id, -> { String }, optional: false, nullable: false
      field :content, -> { String }, optional: false, nullable: false
      field :source_url, -> { String }, optional: true, nullable: true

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

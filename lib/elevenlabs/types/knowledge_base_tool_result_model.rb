# frozen_string_literal: true

module Elevenlabs
  module Types
    class KnowledgeBaseToolResultModel < ::Elevenlabs::Internal::Types::Model
      field :result_type, -> { ::Elevenlabs::Types::KnowledgeBaseToolResultModelResultType }, optional: true, nullable: false
      field :status, -> { ::Elevenlabs::Types::KnowledgeBaseToolStatus }, optional: true, nullable: false
      field :chunk_count, -> { Integer }, optional: true, nullable: false
      field :message, -> { String }, optional: true, nullable: false
      # Document content returned by the cat and keyword strategies.
      field :entries, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::KnowledgeBaseToolResultModelEntriesItem] }, optional: true, nullable: true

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

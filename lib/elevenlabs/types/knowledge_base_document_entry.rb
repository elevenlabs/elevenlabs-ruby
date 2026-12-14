# frozen_string_literal: true

module Elevenlabs
  module Types
    class KnowledgeBaseDocumentEntry < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::KnowledgeBaseDocumentEntryType }, optional: false, nullable: false
      field :document_id, -> { String }, optional: false, nullable: false
      field :content, -> { String }, optional: false, nullable: false
      # Whether the document was cut to the configured character limit.
      field :truncated, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

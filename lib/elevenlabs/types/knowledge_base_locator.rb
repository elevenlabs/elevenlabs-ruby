# frozen_string_literal: true

module Elevenlabs
  module Types
    class KnowledgeBaseLocator < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::KnowledgeBaseDocumentType }, optional: false, nullable: false
      # The name of the knowledge base
      field :name, -> { String }, optional: false, nullable: false
      # The ID of the knowledge base
      field :id, -> { String }, optional: false, nullable: false
      field :usage_mode, -> { ::Elevenlabs::Types::DocumentUsageModeEnum }, optional: true, nullable: false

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

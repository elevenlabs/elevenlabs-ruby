# frozen_string_literal: true

module Elevenlabs
  module Types
    class BodyAddToKnowledgeBaseV1ConvaiKnowledgeBasePost < ::Elevenlabs::Internal::Types::Model
      # A custom, human-readable name for the document.
      field :name, -> { String }, optional: true, nullable: true
      # URL to a page of documentation that the agent will have access to in order to interact with users.
      field :url, -> { String }, optional: true, nullable: false
      # Documentation that the agent will have access to in order to interact with users.
      field :file, -> { String }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(name, 'name', min_length: 1)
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

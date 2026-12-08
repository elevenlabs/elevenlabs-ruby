# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentKnowledgeBaseRagListingEntryResponseModel < ::Elevenlabs::Internal::Types::Model
      # ID of the document or folder.
      field :id, -> { String }, optional: false, nullable: false
      # Name of the document or folder.
      field :name, -> { String }, optional: false, nullable: false
      # Whether the entry is a folder.
      field :is_folder, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentKnowledgeBaseRagListingResponseModel < ::Elevenlabs::Internal::Types::Model
      # Entries the agent would be shown, folders first and then by name. Large folders are cut to the number of entries the agent is shown.
      field :entries, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AgentKnowledgeBaseRagListingEntryResponseModel] }, optional: false, nullable: false
      # Number of entries in the listed folder, including any not returned.
      field :total_count, -> { Integer }, optional: false, nullable: false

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

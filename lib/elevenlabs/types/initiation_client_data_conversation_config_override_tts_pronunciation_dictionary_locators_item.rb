# frozen_string_literal: true

module Elevenlabs
  module Types
    # A locator for other documents to be able to reference a specific dictionary and it's version.
    # This is a pydantic version of PronunciationDictionaryVersionLocatorDBModel.
    # Required to ensure compat with the rest of the agent data models.
    class ConversationInitiationClientDataConversationConfigOverrideTtsPronunciationDictionaryLocatorsItem < ::Elevenlabs::Internal::Types::Model
      # The ID of the pronunciation dictionary
      field :pronunciation_dictionary_id, -> { String }, optional: false, nullable: false
      # The ID of the version of the pronunciation dictionary
      field :version_id, -> { String }, optional: false, nullable: false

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

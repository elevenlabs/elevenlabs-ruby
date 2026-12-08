# frozen_string_literal: true

module Elevenlabs
  module PronunciationDictionaries
    module Types
      class BodyUpdatePronunciationDictionaryV1PronunciationDictionariesPronunciationDictionaryIDPatch < ::Elevenlabs::Internal::Types::Model
        # The id of the pronunciation dictionary
        field :pronunciation_dictionary_id, -> { String }, optional: false, nullable: false
        # Whether to archive the pronunciation dictionary.
        field :archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # The name of the pronunciation dictionary, used for identification only.
        field :name, -> { String }, optional: true, nullable: false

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
end

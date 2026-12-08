# frozen_string_literal: true

module Elevenlabs
  module Types
    class BodyTextToSpeechFullPronunciationDictionaryLocatorsItem < ::Elevenlabs::Internal::Types::Model
      # The ID of the pronunciation dictionary.
      field :pronunciation_dictionary_id, -> { String }, optional: false, nullable: false
      # The ID of the version of the pronunciation dictionary. If not provided, the latest version will be used.
      field :version_id, -> { String }, optional: true, nullable: true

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

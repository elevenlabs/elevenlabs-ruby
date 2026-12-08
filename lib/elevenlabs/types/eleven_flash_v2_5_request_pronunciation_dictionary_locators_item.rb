# frozen_string_literal: true

module Elevenlabs
  module Types
    # A pronunciation dictionary to apply during speech synthesis.
    class ElevenFlashV25RequestPronunciationDictionaryLocatorsItem < ::Elevenlabs::Internal::Types::Model
      # The ID of a pronunciation dictionary created via `POST /v1/pronunciation-dictionaries/add-from-file` or `POST /v1/pronunciation-dictionaries/add-from-rules`.
      field :pronunciation_dictionary_id, -> { String }, optional: false, nullable: false
      # The version of the dictionary to use. Omit to use the latest version.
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

# frozen_string_literal: true

module Elevenlabs
  module PronunciationDictionaries
    module Types
      class BodyAddAPronunciationDictionaryV1PronunciationDictionariesAddFromRulesPost < ::Elevenlabs::Internal::Types::Model
        # List of pronunciation rules. Rule can be either:
        #     an alias rule: {'string_to_replace': 'a', 'type': 'alias', 'alias': 'b', }
        #     or a phoneme rule: {'string_to_replace': 'a', 'type': 'phoneme', 'phoneme': 'b', 'alphabet': 'ipa' }
        field :rules, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::PronunciationDictionaries::Types::BodyAddAPronunciationDictionaryV1PronunciationDictionariesAddFromRulesPostRulesItem] }, optional: false, nullable: false
        # The name of the pronunciation dictionary, used for identification only.
        field :name, -> { String }, optional: false, nullable: false
        # A description of the pronunciation dictionary, used for identification only.
        field :description, -> { String }, optional: true, nullable: true
        # Should be one of 'admin', 'editor' or 'viewer'. If not provided, defaults to no access.
        field :workspace_access, -> { ::Elevenlabs::PronunciationDictionaries::Types::BodyAddAPronunciationDictionaryV1PronunciationDictionariesAddFromRulesPostWorkspaceAccess }, optional: true, nullable: true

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

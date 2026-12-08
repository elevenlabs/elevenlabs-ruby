# frozen_string_literal: true

module Elevenlabs
  module PronunciationDictionaries
    module Types
      class AddPronunciationDictionaryRequest < ::Elevenlabs::Internal::Types::Model
        # The name of the pronunciation dictionary, used for identification only.
        field :name, -> { String }, optional: false, nullable: false
        # A lexicon .pls file which we will use to initialize the project with.
        field :file, -> { String }, optional: true, nullable: true
        # A description of the pronunciation dictionary, used for identification only.
        field :description, -> { String }, optional: true, nullable: true
        # Should be one of 'admin', 'editor' or 'viewer'. If not provided, defaults to no access.
        field :workspace_access, -> { ::Elevenlabs::PronunciationDictionaries::Types::AddPronunciationDictionaryRequestWorkspaceAccess }, optional: true, nullable: true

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

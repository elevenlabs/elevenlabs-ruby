# frozen_string_literal: true

module Elevenlabs
  module Types
    class PronunciationDictionaryAliasRuleRequestModel < ::Elevenlabs::Internal::Types::Model
      # The string to replace. Must be a non-empty string.
      field :string_to_replace, -> { String }, optional: false, nullable: false
      # Whether the rule should match case-sensitively.
      field :case_sensitive, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the rule should only match at word boundaries.
      field :word_boundaries, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The type of the rule.
      field :type, -> { ::Elevenlabs::Types::PronunciationDictionaryAliasRuleRequestModelType }, optional: false, nullable: false
      # The alias for the string to be replaced.
      field :alias_, -> { String }, optional: false, nullable: false, api_name: 'alias'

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class PronunciationDictionaryAliasRuleResponseModel < ::Elevenlabs::Internal::Types::Model
      field :string_to_replace, -> { String }, optional: false, nullable: false
      # Whether the rule matches case-sensitively.
      field :case_sensitive, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the rule only matches at word boundaries.
      field :word_boundaries, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :type, -> { ::Elevenlabs::Types::PronunciationDictionaryAliasRuleResponseModelType }, optional: false, nullable: false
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

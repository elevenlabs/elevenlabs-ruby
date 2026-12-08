# frozen_string_literal: true

module Elevenlabs
  module Types
    class PronunciationDictionaryRulesResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the pronunciation dictionary.
      field :id, -> { String }, optional: false, nullable: false
      # The version ID of the pronunciation dictionary.
      field :version_id, -> { String }, optional: false, nullable: false
      # The number of rules in the version of the pronunciation dictionary.
      field :version_rules_num, -> { Integer }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class LanguageInfo < ::Elevenlabs::Internal::Types::Model
      # The language code (e.g. 'en', 'fr', 'es-ES').
      field :code, -> { String }, optional: false, nullable: false
      # The human-readable language name (e.g. 'English', 'French', 'Spanish (Spain)').
      field :label, -> { String }, optional: false, nullable: false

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

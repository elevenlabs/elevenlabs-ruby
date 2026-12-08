# frozen_string_literal: true

module Elevenlabs
  module Types
    class SingleLanguagesResponse < ::Elevenlabs::Internal::Types::Model
      # Indicates this response contains single languages (not source-to-destination pairs).
      field :kind, -> { ::Elevenlabs::Types::SingleLanguagesResponseKind }, optional: true, nullable: false
      # The list of available languages.
      field :languages, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::LanguageInfo] }, optional: false, nullable: false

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

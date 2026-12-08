# frozen_string_literal: true

module Elevenlabs
  module Types
    class PairedLanguagesResponse < ::Elevenlabs::Internal::Types::Model
      # Indicates this response contains source-to-destination language pairs.
      field :kind, -> { ::Elevenlabs::Types::PairedLanguagesResponseKind }, optional: true, nullable: false
      # The list of available source-to-destination language mappings.
      field :language_pairs, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::LanguagePairInfo] }, optional: false, nullable: false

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

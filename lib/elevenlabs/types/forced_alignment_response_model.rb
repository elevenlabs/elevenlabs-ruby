# frozen_string_literal: true

module Elevenlabs
  module Types
    # Model representing the response from the aligner service.
    class ForcedAlignmentResponseModel < ::Elevenlabs::Internal::Types::Model
      # List of characters with their timing information.
      field :characters, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ForcedAlignmentCharacterResponseModel] }, optional: false, nullable: false
      # List of words with their timing information.
      field :words, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ForcedAlignmentWordResponseModel] }, optional: false, nullable: false
      # The average alignment loss/confidence score for the entire transcript, calculated from all characters.
      field :loss, -> { Float }, optional: false, nullable: false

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

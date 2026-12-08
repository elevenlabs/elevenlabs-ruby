# frozen_string_literal: true

module Elevenlabs
  module Types
    class TranscriptionOrderItemRequest < ::Elevenlabs::Internal::Types::Model
      # The type of order item.
      field :kind, -> { ::Elevenlabs::Types::TranscriptionOrderItemRequestKind }, optional: true, nullable: false
      # The IDs of the uploaded media files to transcribe.
      field :media_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # The language code of the source media (e.g. 'en', 'es').
      field :source_language, -> { String }, optional: false, nullable: false
      # Whether to transcribe every word exactly, including filler words.
      field :verbatim, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Optional free-text instructions for the transcription team.
      field :instructions, -> { String }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_array!(media_ids, 'media_ids', max_items: 50)
      end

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

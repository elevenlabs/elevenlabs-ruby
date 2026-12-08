# frozen_string_literal: true

module Elevenlabs
  module Types
    class DubOrderItemRequest < ::Elevenlabs::Internal::Types::Model
      # The type of order item.
      field :kind, -> { ::Elevenlabs::Types::DubOrderItemRequestKind }, optional: true, nullable: false
      field :media_id, -> { String }, optional: false, nullable: false
      # The language code of the source media (e.g. 'en', 'es').
      field :source_language, -> { String }, optional: false, nullable: false
      # List of target language codes to dub the media into.
      field :destination_languages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # Whether to generate captions for the dubbed outputs.
      field :include_captions, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether to generate captions for the source language.
      field :include_source_captions, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Optional free-text instructions for the dubbing team.
      field :instructions, -> { String }, optional: true, nullable: true
      # Whether captions should use SDH format, which includes descriptions for deaf and hard-of-hearing viewers.
      field :captions_sdh, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(media_id, 'media_id', pattern: /^prodmedia_[a-z0-9]{26}$/)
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

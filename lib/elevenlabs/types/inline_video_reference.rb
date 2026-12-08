# frozen_string_literal: true

module Elevenlabs
  module Types
    # A video passed inline as base64. The video is stored as an ephemeral
    # asset with no guaranteed retention: it may be deleted at any time after
    # the generation completes. To keep an input and reuse it across
    # generations, upload it via the assets API (`POST /v1/assets`) and pass
    # an `asset` reference instead.
    class InlineVideoReference < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::InlineVideoReferenceType }, optional: false, nullable: false
      # The media file's bytes, base64-encoded (standard alphabet). Up to 25MB decoded.
      field :content_base64, -> { String }, optional: false, nullable: false
      # The MIME type of the encoded video.
      field :mime_type, -> { ::Elevenlabs::Types::InlineVideoReferenceMimeType }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(content_base64, 'content_base64', max_length: 34_952_536)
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

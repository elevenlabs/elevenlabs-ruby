# frozen_string_literal: true

module Elevenlabs
  module Types
    # A completed media generation and its output.
    class MediaGenerationCompletedResponse < ::Elevenlabs::Internal::Types::Model
      # The unique identifier of the generation.
      field :id, -> { String }, optional: false, nullable: false
      # The lifecycle status of the generation.
      field :status, -> { ::Elevenlabs::Types::MediaGenerationCompletedResponseStatus }, optional: false, nullable: false
      # A signed URL to download the generated media from. It expires about an hour after this response is returned; fetch the generation again for a fresh URL.
      field :content_url, -> { String }, optional: false, nullable: false
      # The MIME type of the generated media.
      field :content_mime_type, -> { String }, optional: false, nullable: false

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

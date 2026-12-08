# frozen_string_literal: true

module Elevenlabs
  module Types
    class OrderMediaResponse < ::Elevenlabs::Internal::Types::Model
      field :media_id, -> { String }, optional: false, nullable: false
      # The original filename of the uploaded media.
      field :name, -> { String }, optional: false, nullable: false
      # The MIME type of the media file (e.g. 'video/mp4').
      field :content_type, -> { String }, optional: false, nullable: false
      # The detected or declared language of the media, if available.
      field :language, -> { String }, optional: true, nullable: true
      # A time-limited URL to download the media file.
      field :signed_url, -> { String }, optional: false, nullable: false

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

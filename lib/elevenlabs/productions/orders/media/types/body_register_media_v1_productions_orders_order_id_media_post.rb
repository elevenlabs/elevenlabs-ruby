# frozen_string_literal: true

module Elevenlabs
  module Productions
    module Orders
      module Media
        module Types
          class BodyRegisterMediaV1ProductionsOrdersOrderIDMediaPost < ::Elevenlabs::Internal::Types::Model
            # The ID of the order to which this media will be attached.
            field :order_id, -> { String }, optional: false, nullable: false
            # The language code of the media content (e.g. 'en', 'es-ES'). Must be a supported source language for some order item kind.
            field :declared_language, -> { String }, optional: false, nullable: false
            # The media file to upload. Mutually exclusive with media_url.
            field :media, -> { String }, optional: true, nullable: true
            # A URL to fetch the media file from. Mutually exclusive with media.
            field :media_url, -> { String }, optional: true, nullable: true
            # The filename for URL-sourced media (e.g. 'example.mp4'). Required when using media_url.
            field :media_url_filename, -> { String }, optional: true, nullable: true
            # The MIME type for URL-sourced media (e.g. 'video/mp4'). Required when using media_url.
            field :media_url_content_type, -> { String }, optional: true, nullable: true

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
    end
  end
end

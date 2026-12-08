# frozen_string_literal: true

module Elevenlabs
  module Types
    class DubbingMediaMetadata < ::Elevenlabs::Internal::Types::Model
      # The content type of the media.
      field :content_type, -> { String }, optional: false, nullable: false
      # The duration of the media in seconds.
      field :duration, -> { Float }, optional: false, nullable: false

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

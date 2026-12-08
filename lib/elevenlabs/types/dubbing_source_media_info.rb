# frozen_string_literal: true

module Elevenlabs
  module Types
    # Metadata about the project's source media.
    class DubbingSourceMediaInfo < ::Elevenlabs::Internal::Types::Model
      # Original filename of the uploaded source media (null for URL sources).
      field :filename, -> { String }, optional: true, nullable: true
      # Duration of the source media, in seconds.
      field :duration_s, -> { Float }, optional: true, nullable: true
      # Whether the source media contains a video stream.
      field :has_video, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # MIME type of the uploaded source media (null for URL sources).
      field :mime_type, -> { String }, optional: true, nullable: true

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

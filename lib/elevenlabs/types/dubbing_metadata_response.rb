# frozen_string_literal: true

module Elevenlabs
  module Types
    class DubbingMetadataResponse < ::Elevenlabs::Internal::Types::Model
      # The ID of the dubbing project.
      field :dubbing_id, -> { String }, optional: false, nullable: false
      # The name of the dubbing project.
      field :name, -> { String }, optional: false, nullable: false
      # The state this dub is in.
      field :status, -> { String }, optional: false, nullable: false
      # Once dubbing has completed, the ISO-639-1 code of the original media's source language.
      field :source_language, -> { String }, optional: false, nullable: true
      # The ISO-639-1 code of the languages this media has been dubbed into.
      field :target_languages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # Whether this dubbing project is editable in Dubbing Studio.
      field :editable, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Timestamp this dub was created.
      field :created_at, -> { String }, optional: false, nullable: false
      # Metadata, such as the length in seconds and content type, of the dubbed content.
      field :media_metadata, -> { ::Elevenlabs::Types::DubbingMediaMetadata }, optional: true, nullable: true
      # Error message indicate, if this dub has failed, what happened.
      field :error, -> { String }, optional: true, nullable: true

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

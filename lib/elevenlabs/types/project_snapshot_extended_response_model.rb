# frozen_string_literal: true

module Elevenlabs
  module Types
    class ProjectSnapshotExtendedResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the project snapshot.
      field :project_snapshot_id, -> { String }, optional: false, nullable: false
      # The ID of the project.
      field :project_id, -> { String }, optional: false, nullable: false
      # The creation date of the project snapshot.
      field :created_at_unix, -> { Integer }, optional: false, nullable: false
      # The name of the project snapshot.
      field :name, -> { String }, optional: false, nullable: false
      # (Deprecated)
      field :audio_upload, -> { Object }, optional: true, nullable: true
      # (Deprecated)
      field :zip_upload, -> { Object }, optional: true, nullable: true
      field :character_alignments, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::CharacterAlignmentModel] }, optional: false, nullable: false
      # The total duration of the audio in seconds.
      field :audio_duration_secs, -> { Float }, optional: false, nullable: false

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

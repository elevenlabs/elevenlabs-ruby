# frozen_string_literal: true

module Elevenlabs
  module Types
    class ChapterSnapshotExtendedResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the chapter snapshot.
      field :chapter_snapshot_id, -> { String }, optional: false, nullable: false
      # The ID of the project.
      field :project_id, -> { String }, optional: false, nullable: false
      # The ID of the chapter.
      field :chapter_id, -> { String }, optional: false, nullable: false
      # The creation date of the chapter snapshot.
      field :created_at_unix, -> { Integer }, optional: false, nullable: false
      # The name of the chapter snapshot.
      field :name, -> { String }, optional: false, nullable: false
      field :character_alignments, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::CharacterAlignmentModel] }, optional: false, nullable: false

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

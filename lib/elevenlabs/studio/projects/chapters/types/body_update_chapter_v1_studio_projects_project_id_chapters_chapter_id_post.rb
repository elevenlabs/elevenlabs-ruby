# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Projects
      module Chapters
        module Types
          class BodyUpdateChapterV1StudioProjectsProjectIDChaptersChapterIDPost < ::Elevenlabs::Internal::Types::Model
            # The ID of the project to be used. You can use the [List projects](/docs/api-reference/studio/get-projects) endpoint to list all the available projects.
            field :project_id, -> { String }, optional: false, nullable: false
            # The ID of the chapter to be used. You can use the [List project chapters](/docs/api-reference/studio/get-chapters) endpoint to list all the available chapters.
            field :chapter_id, -> { String }, optional: false, nullable: false
            # The name of the chapter, used for identification only.
            field :name, -> { String }, optional: true, nullable: true
            # The chapter content to use.
            field :content, -> { ::Elevenlabs::Types::ChapterContentInputModel }, optional: true, nullable: true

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

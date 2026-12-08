# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Projects
      module Chapters
        module Types
          class BodyCreateChapterV1StudioProjectsProjectIDChaptersPost < ::Elevenlabs::Internal::Types::Model
            # The ID of the Studio project.
            field :project_id, -> { String }, optional: false, nullable: false
            # The name of the chapter, used for identification only.
            field :name, -> { String }, optional: false, nullable: false
            # An optional URL from which we will extract content to initialize the Studio project. If this is set, 'from_url' and 'from_content' must be null. If neither 'from_url', 'from_document', 'from_content' are provided we will initialize the Studio project as blank.
            field :from_url, -> { String }, optional: true, nullable: true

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

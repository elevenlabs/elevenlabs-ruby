# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Projects
      module Types
        class BodyUpdateStudioProjectV1StudioProjectsProjectIDPost < ::Elevenlabs::Internal::Types::Model
          # The ID of the project to be used. You can use the [List projects](/docs/api-reference/studio/get-projects) endpoint to list all the available projects.
          field :project_id, -> { String }, optional: false, nullable: false
          # The name of the Studio project, used for identification only.
          field :name, -> { String }, optional: false, nullable: false
          # The voice_id that corresponds to the default voice used for new titles.
          field :default_title_voice_id, -> { String }, optional: false, nullable: false
          # The voice_id that corresponds to the default voice used for new paragraphs.
          field :default_paragraph_voice_id, -> { String }, optional: false, nullable: false
          # An optional name of the author of the Studio project, this will be added as metadata to the mp3 file on Studio project or chapter download.
          field :title, -> { String }, optional: true, nullable: true
          # An optional name of the author of the Studio project, this will be added as metadata to the mp3 file on Studio project or chapter download.
          field :author, -> { String }, optional: true, nullable: true
          # An optional ISBN number of the Studio project you want to create, this will be added as metadata to the mp3 file on Studio project or chapter download.
          field :isbn_number, -> { String }, optional: true, nullable: true
          # When the Studio project is downloaded, should the returned audio have postprocessing in order to make it compliant with audiobook normalized volume requirements
          field :volume_normalization, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

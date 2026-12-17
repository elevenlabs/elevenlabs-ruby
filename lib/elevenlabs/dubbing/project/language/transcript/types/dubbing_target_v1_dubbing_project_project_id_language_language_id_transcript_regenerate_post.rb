# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Project
      module Language
        module Transcript
          module Types
            class BodyRegenerateDubbingTargetV1DubbingProjectProjectIdLanguageLanguageIdTranscriptRegeneratePost < ::Elevenlabs::Internal::Types::Model
              # Identifier of the dubbing project.
              field :project_id, -> { String }, optional: false, nullable: false
              # Identifier of the language target.
              field :language_id, -> { String }, optional: false, nullable: false
              # Segments to re-dub even though they have not been edited, for a fresh take. Billed like edited segments. Edited segments are re-dubbed either way.
              field :segment_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

              def validate!
                ::Elevenlabs::Validator.validate_array!(segment_ids, 'segment_ids', max_items: 500)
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
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Project
      module Transcript
        module Types
          # Edit several source segments at once, applied atomically (all succeed or none do).
          class DubbingBulkSegmentUpdateRequest < ::Elevenlabs::Internal::Types::Model
            # Identifier of the dubbing project.
            field :project_id, -> { String }, optional: false, nullable: false
            # Map of segment ID to the partial update to apply to that segment. At least one entry and at most 500.
            field :segments, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::DubbingSegmentUpdateRequest] }, optional: false, nullable: false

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

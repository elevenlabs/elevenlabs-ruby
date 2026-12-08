# frozen_string_literal: true

module Elevenlabs
  module ForcedAlignment
    module Types
      class BodyCreateForcedAlignmentV1ForcedAlignmentPost < ::Elevenlabs::Internal::Types::Model
        # The file to align. All major audio formats are supported. The file size must be less than 1GB.
        field :file, -> { String }, optional: false, nullable: false
        # The text to align with the audio. The input text can be in any format, however diarization is not supported at this time.
        field :text, -> { String }, optional: false, nullable: false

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

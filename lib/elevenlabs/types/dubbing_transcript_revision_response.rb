# frozen_string_literal: true

module Elevenlabs
  module Types
    # The new revision after a source edit that returns no segment, such as a delete.
    class DubbingTranscriptRevisionResponse < ::Elevenlabs::Internal::Types::Model
      # The project's source-transcript revision after this edit.
      field :revision, -> { Integer }, optional: false, nullable: false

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

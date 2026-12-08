# frozen_string_literal: true

module Elevenlabs
  module Types
    # A partial edit to a target segment. An omitted field is left unchanged; a provided `null`
    # clears it (see each field for what clearing means).
    class DubbingTargetSegmentUpdateRequest < ::Elevenlabs::Internal::Types::Model
      # New translated text, or null to mark the segment for re-translation.
      field :translation, -> { String }, optional: true, nullable: true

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

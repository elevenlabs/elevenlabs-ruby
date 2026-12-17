# frozen_string_literal: true

module Elevenlabs
  module Types
    # The accepted re-dub: what it covers and what it cost.
    class DubbingRegenerateResponse < ::Elevenlabs::Internal::Types::Model
      # The segments this re-dub re-synthesizes: those with edits to apply and those named in `segment_ids`.
      field :regenerated_segment_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # Seconds of audio this re-dub covers — the edited regions only, never the whole target. `charged_seconds` is the part of it that was billed.
      field :regenerated_seconds, -> { Float }, optional: false, nullable: false
      # Seconds actually billed, after the free-regeneration allowance. Zero when the re-dub cost nothing — either the allowance covered all of it, or the project's included generation did.
      field :charged_seconds, -> { Float }, optional: false, nullable: false
      # Free-regeneration seconds left for this language target after this re-dub. The allowance is the source's own duration.
      field :free_regeneration_seconds_remaining, -> { Float }, optional: false, nullable: false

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

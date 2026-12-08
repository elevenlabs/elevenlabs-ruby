# frozen_string_literal: true

module Elevenlabs
  module Types
    # A transcript produced by the optional transcript edit (text only, untimed).
    class EditedTranscriptResponse < ::Elevenlabs::Internal::Types::Model
      field :kind, -> { ::Elevenlabs::Types::EditedTranscriptResponseKind }, optional: false, nullable: false
      # The edited transcript text.
      field :text, -> { String }, optional: false, nullable: false
      # The edited transcript text. Same value as `text`; matches the `edited_text` field of the realtime `edited_transcript` event.
      field :edited_text, -> { String }, optional: true, nullable: false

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

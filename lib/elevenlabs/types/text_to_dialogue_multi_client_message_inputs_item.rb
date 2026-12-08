# frozen_string_literal: true

module Elevenlabs
  module Types
    class TextToDialogueMultiClientMessageInputsItem < ::Elevenlabs::Internal::Types::Model
      # Text to convert to speech.
      field :text, -> { String }, optional: false, nullable: false
      # Voice ID for this segment.
      field :voice_id, -> { String }, optional: false, nullable: false
      # Signal that this input starts a new speaker turn for prosody continuity.
      field :new_turn, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

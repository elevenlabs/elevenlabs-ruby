# frozen_string_literal: true

module Elevenlabs
  module Types
    class FinalAudioForTurnMulti < ::Elevenlabs::Internal::Types::Model
      # Signals the end of audio for a turn. Emitted after each explicit flush, new_turn/voice-switch boundary, and on connection close. All of the turn's audio, including any bytes buffered by streaming codecs (MP3, Opus, etc.), is delivered before this marker.
      field :is_final_audio_for_turn, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Identifies which context this response belongs to. Only set on the multi-context endpoint; omitted (None) on the single-context endpoint.
      field :context_id, -> { String }, optional: true, nullable: false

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

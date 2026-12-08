# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoiceSegment < ::Elevenlabs::Internal::Types::Model
      # The voice ID used for this segment
      field :voice_id, -> { String }, optional: false, nullable: false
      # Start time of this voice segment
      field :start_time_seconds, -> { Float }, optional: false, nullable: false
      # End time of this voice segment
      field :end_time_seconds, -> { Float }, optional: false, nullable: false
      # Start index in the characters array
      field :character_start_index, -> { Integer }, optional: false, nullable: false
      # End index in the characters array (exclusive)
      field :character_end_index, -> { Integer }, optional: false, nullable: false
      # Line of the dialogue (script) that this segment is a part of.
      field :dialogue_input_index, -> { Integer }, optional: false, nullable: false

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

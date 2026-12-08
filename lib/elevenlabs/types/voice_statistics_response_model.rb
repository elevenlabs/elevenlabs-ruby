# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoiceStatisticsResponseModel < ::Elevenlabs::Internal::Types::Model
      # The project voice reference ID.
      field :project_voice_ref_id, -> { String }, optional: false, nullable: false
      # The number of unconverted characters for this voice.
      field :characters_unconverted, -> { Integer }, optional: false, nullable: false
      # The number of converted characters for this voice.
      field :characters_converted, -> { Integer }, optional: false, nullable: false
      # The number of credits needed to convert the remaining audio for this voice.
      field :credits_needed_to_convert, -> { Integer }, optional: true, nullable: true
      # The voice ID.
      field :voice_id, -> { String }, optional: true, nullable: false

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

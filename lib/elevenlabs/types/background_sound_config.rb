# frozen_string_literal: true

module Elevenlabs
  module Types
    class BackgroundSoundConfig < ::Elevenlabs::Internal::Types::Model
      # The type of background sound source.
      field :source_type, -> { ::Elevenlabs::Types::BackgroundSoundSourceType }, optional: true, nullable: true
      # Identifier for the sound source.
      field :source_id, -> { ::Elevenlabs::Types::BackgroundSoundPresetID }, optional: true, nullable: true
      # Volume level for background sound (0.01 to 1.0).
      field :volume, -> { Float }, optional: true, nullable: false
      # Apply a crossfade at the loop boundary to avoid audible pops when the sound loops.
      field :crossfade_loop, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        Validator.validate_number!(volume, 'volume', min: 0.01, max: 1)
      end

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

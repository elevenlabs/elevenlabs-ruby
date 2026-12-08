# frozen_string_literal: true

module Elevenlabs
  module Types
    # Audio effects applied to generated speech: a filter preset, perceived distance, a reverb
    # environment, a background noise bed, and stereo panning. Leave every field at its default
    # to get unprocessed audio.
    class EffectsSpecOutput < ::Elevenlabs::Internal::Types::Model
      # ID of a filter preset that colors the voice, such as `phone` or `old_radio`. List valid IDs with `GET /v1/audio-effects/catalog`.
      field :filter_preset_id, -> { String }, optional: false, nullable: true
      # How far the speaker sounds from the microphone, from 0 (close, unchanged) to 1 (far). Higher values roll off low and high frequencies and, when an environment is set, shift the balance from the dry voice toward the reverb.
      field :distance, -> { Float }, optional: false, nullable: false
      # ID of a reverb environment that places the voice in a space, such as `small_room` or `hall`. List valid IDs with `GET /v1/audio-effects/catalog`. Reverb is rendered in stereo and adds a tail of up to several seconds after the speech ends.
      field :environment_id, -> { String }, optional: false, nullable: true
      # ID of a background noise bed looped under the voice, such as `cafe` or `keyboard`. List valid IDs with `GET /v1/audio-effects/catalog`.
      field :background_noise_id, -> { String }, optional: false, nullable: true
      # How much of the voice feeds the reverb, from 0 (none) to 1 (full). Only applies when `environment_id` is set; 0 turns the reverb off.
      field :send_level, -> { Float }, optional: false, nullable: false
      # Stereo position of the voice, from -1 (hard left) through 0 (center) to 1 (hard right). Only the voice is panned; reverb and background noise stay centered.
      field :pan, -> { Float }, optional: false, nullable: false

      def validate!
        Validator.validate_number!(distance, 'distance', min: 0, max: 1)
        Validator.validate_number!(send_level, 'send_level', min: 0, max: 1)
        Validator.validate_number!(pan, 'pan', min: -1, max: 1)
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

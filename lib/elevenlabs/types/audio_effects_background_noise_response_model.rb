# frozen_string_literal: true

module Elevenlabs
  module Types
    class AudioEffectsBackgroundNoiseResponseModel < ::Elevenlabs::Internal::Types::Model
      # Value for `audio_effects.background_noise_id`.
      field :background_noise_id, -> { String }, optional: false, nullable: false
      # Display name.
      field :name, -> { String }, optional: false, nullable: false
      # What the noise bed sounds like.
      field :description, -> { String }, optional: false, nullable: true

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

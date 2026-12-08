# frozen_string_literal: true

module Elevenlabs
  module Types
    class AudioEffectsFilterPresetResponseModel < ::Elevenlabs::Internal::Types::Model
      # Value for `audio_effects.filter_preset_id`.
      field :filter_preset_id, -> { String }, optional: false, nullable: false
      # Display name.
      field :name, -> { String }, optional: false, nullable: false
      # What the preset sounds like.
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

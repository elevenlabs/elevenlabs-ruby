# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoiceAccentResponseModel < ::Elevenlabs::Internal::Types::Model
      # The accent value used for filtering shared voices via the `accent` query parameter on `GET /v1/shared-voices`.
      field :accent, -> { String }, optional: false, nullable: false
      # The language code this accent belongs to, e.g. `en`.
      field :language, -> { String }, optional: false, nullable: false
      # The full accent code, e.g. `en-american`.
      field :code, -> { String }, optional: false, nullable: false
      # The human-readable accent name, e.g. `American`.
      field :name, -> { String }, optional: false, nullable: false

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

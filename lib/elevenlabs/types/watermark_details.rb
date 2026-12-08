# frozen_string_literal: true

module Elevenlabs
  module Types
    class WatermarkDetails < ::Elevenlabs::Internal::Types::Model
      # Product that generated the audio, when known.
      field :product, -> { String }, optional: true, nullable: true
      # Generating model, when known.
      field :model, -> { String }, optional: true, nullable: true
      # Generation time, when known.
      field :generated_at, -> { String }, optional: true, nullable: true
      # Identifier of the matched generation record, when known.
      field :unique_id, -> { String }, optional: true, nullable: true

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

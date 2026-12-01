# frozen_string_literal: true

module Elevenlabs
  module Types
    class GptImage25SunburstRequest < ::Elevenlabs::Internal::Types::Model
      field :webhook, -> { ::Elevenlabs::Types::WebhookTarget }, optional: true, nullable: false
      field :prompt, -> { String }, optional: false, nullable: false
      field :images, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ImageReference] }, optional: true, nullable: false
      field :mask, -> { ::Elevenlabs::Types::ImageReference }, optional: true, nullable: false
      field :quality, -> { ::Elevenlabs::Types::GptImage25SunburstRequestQuality }, optional: true, nullable: false
      field :aspect_ratio, -> { ::Elevenlabs::Types::GptImage25SunburstRequestAspectRatio }, optional: true, nullable: false
      field :resolution, -> { ::Elevenlabs::Types::GptImage25SunburstRequestResolution }, optional: true, nullable: false
      field :background, -> { ::Elevenlabs::Types::GptImage25SunburstRequestBackground }, optional: true, nullable: false
      field :model_id, -> { ::Elevenlabs::Types::GptImage25SunburstRequestModelID }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(images, 'images', max_items: 10)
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

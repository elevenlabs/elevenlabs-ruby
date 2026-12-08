# frozen_string_literal: true

module Elevenlabs
  module Types
    # Request body for the OpenAI GPT Image 1.5 model. This model was retired on
    # December 1, 2026, and requests that name it fail with a `410`
    # `model_retired` error. Use `gpt-image-2.5-sunburst` instead.
    class GptImage15Request < ::Elevenlabs::Internal::Types::Model
      # Include to send the generation's result to the workspace's configured flows webhooks once it completes or fails. The webhook payload matches the terminal response of the corresponding GET endpoint.
      field :webhook, -> { ::Elevenlabs::Types::WebhookTarget }, optional: true, nullable: false
      # A text description of the image to generate.
      field :prompt, -> { String }, optional: false, nullable: false
      # Up to 5 reference images to edit or draw from.
      field :images, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ImageReference] }, optional: true, nullable: false
      # An image whose fully transparent areas mark where the first reference image may be edited; requires `images`.
      field :mask, -> { ::Elevenlabs::Types::ImageReference }, optional: true, nullable: false
      # The quality of the output image.
      field :quality, -> { ::Elevenlabs::Types::GptImage15RequestQuality }, optional: true, nullable: false
      # The background of the output image. With `auto`, the model picks the background that suits the image.
      field :background, -> { ::Elevenlabs::Types::GptImage15RequestBackground }, optional: true, nullable: false
      # The aspect ratio of the output image.
      field :aspect_ratio, -> { ::Elevenlabs::Types::GptImage15RequestAspectRatio }, optional: true, nullable: false
      # The model to use for the generation.
      field :model_id, -> { ::Elevenlabs::Types::GptImage15RequestModelID }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(images, 'images', max_items: 5)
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

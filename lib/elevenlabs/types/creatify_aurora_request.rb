# frozen_string_literal: true

module Elevenlabs
  module Types
    # Request body for the Creatify Aurora lipsync video model.
    class CreatifyAuroraRequest < ::Elevenlabs::Internal::Types::Model
      # Include to send the generation's result to the workspace's configured flows webhooks once it completes or fails. The webhook payload matches the terminal response of the corresponding GET endpoint.
      field :webhook, -> { ::Elevenlabs::Types::WebhookTarget }, optional: true, nullable: true
      # The model to use for the generation.
      field :model_id, -> { ::Elevenlabs::Types::CreatifyAuroraRequestModelID }, optional: false, nullable: false
      field :image, -> { ::Elevenlabs::Types::ImageReference }, optional: false, nullable: false
      field :audio, -> { ::Elevenlabs::Types::AudioReference }, optional: false, nullable: false
      # The resolution of the output video.
      field :resolution, -> { ::Elevenlabs::Types::CreatifyAuroraRequestResolution }, optional: true, nullable: false
      # How strongly the generation adheres to the input image. Omit to use the model's default.
      field :guidance_scale, -> { Float }, optional: true, nullable: true
      # How strongly the lip movements adhere to the audio. Omit to use the model's default.
      field :audio_guidance_scale, -> { Float }, optional: true, nullable: true

      def validate!
        Validator.validate_number!(guidance_scale, 'guidance_scale', min: 0, max: 5)
        Validator.validate_number!(audio_guidance_scale, 'audio_guidance_scale', min: 0, max: 5)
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

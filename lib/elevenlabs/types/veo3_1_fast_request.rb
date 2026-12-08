# frozen_string_literal: true

module Elevenlabs
  module Types
    # Request body for the Google Veo 3.1 Fast video model.
    class Veo31FastRequest < ::Elevenlabs::Internal::Types::Model
      # Include to send the generation's result to the workspace's configured flows webhooks once it completes or fails. The webhook payload matches the terminal response of the corresponding GET endpoint.
      field :webhook, -> { ::Elevenlabs::Types::WebhookTarget }, optional: true, nullable: false
      # A text description of the video to generate.
      field :prompt, -> { String }, optional: false, nullable: false
      # A text description of what the video should avoid.
      field :negative_prompt, -> { String }, optional: true, nullable: true
      # A seed for reproducible generation: the same seed and inputs give similar output across generations. Omit for random.
      field :seed, -> { Integer }, optional: true, nullable: true
      # Whether the model may rewrite the prompt to improve results.
      field :enhance_prompt, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The duration of the output video in seconds.
      field :duration_secs, -> { ::Elevenlabs::Types::Veo31FastRequestDurationSecs }, optional: true, nullable: false
      # The aspect ratio of the output video.
      field :aspect_ratio, -> { ::Elevenlabs::Types::Veo31FastRequestAspectRatio }, optional: true, nullable: false
      # The resolution of the output video.
      field :resolution, -> { ::Elevenlabs::Types::Veo31FastRequestResolution }, optional: true, nullable: false
      # Whether to generate audio with the video.
      field :generate_audio, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The image to use as the video's first frame.
      field :start_frame, -> { ::Elevenlabs::Types::ImageReference }, optional: true, nullable: false
      # The image to use as the video's last frame.
      field :end_frame, -> { ::Elevenlabs::Types::ImageReference }, optional: true, nullable: false
      # Up to 3 reference images to draw subjects or style from. Cannot be combined with `start_frame`/`end_frame`, and requires the 8-second duration.
      field :images, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VeoImageReference] }, optional: true, nullable: false
      # The model to use for the generation.
      field :model_id, -> { ::Elevenlabs::Types::Veo31FastRequestModelID }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(images, 'images', max_items: 3)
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

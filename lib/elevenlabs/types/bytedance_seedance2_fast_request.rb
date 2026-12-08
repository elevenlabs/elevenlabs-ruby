# frozen_string_literal: true

module Elevenlabs
  module Types
    # Request body for the ByteDance Seedance 2.0 Fast video model.
    #
    # ByteDance models are disabled by default and require explicit approval
    # before use. Contact support to request access.
    class BytedanceSeedance2FastRequest < ::Elevenlabs::Internal::Types::Model
      # Include to send the generation's result to the workspace's configured flows webhooks once it completes or fails. The webhook payload matches the terminal response of the corresponding GET endpoint.
      field :webhook, -> { ::Elevenlabs::Types::WebhookTarget }, optional: true, nullable: false
      # A text description of the video to generate.
      field :prompt, -> { String }, optional: false, nullable: false
      # The aspect ratio of the output video. With `auto`, the model picks an aspect ratio based on the inputs.
      field :aspect_ratio, -> { ::Elevenlabs::Types::BytedanceSeedance2FastRequestAspectRatio }, optional: true, nullable: false
      # The duration of the output video in seconds.
      field :duration_secs, -> { Integer }, optional: true, nullable: false
      # A seed for reproducible generation: the same seed and inputs give similar output across generations. Omit for random.
      field :seed, -> { Integer }, optional: true, nullable: true
      # Whether to generate audio with the video.
      field :generate_audio, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The image to use as the video's first frame.
      field :start_frame, -> { ::Elevenlabs::Types::ImageReference }, optional: true, nullable: false
      # The image to use as the video's last frame.
      field :end_frame, -> { ::Elevenlabs::Types::ImageReference }, optional: true, nullable: false
      # Up to 9 reference images to draw subjects from. Cannot be combined with `start_frame`/`end_frame`.
      field :images, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ImageReference] }, optional: true, nullable: false
      # Up to 3 reference videos to draw subjects or motion from. Cannot be combined with `start_frame`/`end_frame`.
      field :videos, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VideoReference] }, optional: true, nullable: false
      # Up to 3 reference audios, e.g. for lipsync. Requires at least one of `images` or `videos`, and cannot be combined with `start_frame`/`end_frame`.
      field :audios, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AudioReference] }, optional: true, nullable: false
      # The model to use for the generation.
      field :model_id, -> { ::Elevenlabs::Types::BytedanceSeedance2FastRequestModelID }, optional: false, nullable: false
      # The resolution of the output video.
      field :resolution, -> { ::Elevenlabs::Types::BytedanceSeedance2FastRequestResolution }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(duration_secs, 'duration_secs', min: 4, max: 15)
        ::Elevenlabs::Validator.validate_array!(images, 'images', max_items: 9)
        ::Elevenlabs::Validator.validate_array!(videos, 'videos', max_items: 3)
        ::Elevenlabs::Validator.validate_array!(audios, 'audios', max_items: 3)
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

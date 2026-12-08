# frozen_string_literal: true

module Elevenlabs
  module Types
    # Request body for the Creatify Aurora 2.0 lipsync video model.
    class CreatifyAurora2Request < ::Elevenlabs::Internal::Types::Model
      # Include to send the generation's result to the workspace's configured flows webhooks once it completes or fails. The webhook payload matches the terminal response of the corresponding GET endpoint.
      field :webhook, -> { ::Elevenlabs::Types::WebhookTarget }, optional: true, nullable: false
      # The model to use for the generation.
      field :model_id, -> { ::Elevenlabs::Types::CreatifyAurora2RequestModelID }, optional: false, nullable: false
      field :image, -> { ::Elevenlabs::Types::ImageReference }, optional: false, nullable: false
      field :audio, -> { ::Elevenlabs::Types::AudioReference }, optional: false, nullable: false
      # The resolution of the output video.
      field :resolution, -> { ::Elevenlabs::Types::CreatifyAurora2RequestResolution }, optional: true, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreatifyAurora2Request < ::Elevenlabs::Internal::Types::Model
      field :webhook, -> { ::Elevenlabs::Types::WebhookTarget }, optional: true, nullable: false
      field :model_id, -> { ::Elevenlabs::Types::CreatifyAurora2RequestModelID }, optional: false, nullable: false
      field :image, -> { ::Elevenlabs::Types::ImageReference }, optional: false, nullable: false
      field :audio, -> { ::Elevenlabs::Types::AudioReference }, optional: false, nullable: false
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

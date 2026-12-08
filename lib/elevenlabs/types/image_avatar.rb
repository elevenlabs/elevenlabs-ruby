# frozen_string_literal: true

module Elevenlabs
  module Types
    class ImageAvatar < ::Elevenlabs::Internal::Types::Model
      # The type of the avatar
      field :type, -> { ::Elevenlabs::Types::ImageAvatarType }, optional: true, nullable: false
      # The URL of the avatar
      field :url, -> { String }, optional: true, nullable: false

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

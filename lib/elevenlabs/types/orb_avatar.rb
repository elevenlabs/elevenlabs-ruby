# frozen_string_literal: true

module Elevenlabs
  module Types
    class OrbAvatar < ::Elevenlabs::Internal::Types::Model
      # The type of the avatar
      field :type, -> { ::Elevenlabs::Types::OrbAvatarType }, optional: true, nullable: false
      # The first color of the avatar
      field :color1, -> { String }, optional: true, nullable: false, api_name: 'color_1'
      # The second color of the avatar
      field :color2, -> { String }, optional: true, nullable: false, api_name: 'color_2'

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

# frozen_string_literal: true

module Elevenlabs
  module AudioNative
    module Types
      class BodyUpdateAudioNativeContentFromURLV1AudioNativeContentPost < ::Elevenlabs::Internal::Types::Model
        # URL of the page to extract content from.
        field :url, -> { String }, optional: false, nullable: false
        # Author used in the player and inserted at the start of the uploaded article. If not provided, the default author set in the Player settings is used.
        field :author, -> { String }, optional: true, nullable: true
        # Title used in the player and inserted at the top of the uploaded article. If not provided, the default title set in the Player settings is used.
        field :title, -> { String }, optional: true, nullable: true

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
end

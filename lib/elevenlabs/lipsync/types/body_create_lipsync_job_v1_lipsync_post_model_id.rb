# frozen_string_literal: true

module Elevenlabs
  module Lipsync
    module Types
      module BodyCreateLipsyncJobV1LipsyncPostModelId
        extend ::Elevenlabs::Internal::Types::Enum

        ELEVEN_LIPSYNC_V1 = :eleven_lipsync_v1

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

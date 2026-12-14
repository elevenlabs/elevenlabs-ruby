# frozen_string_literal: true

module Elevenlabs
  module Types
    module PostCallWebhookType
      extend ::Elevenlabs::Internal::Types::Enum

      TRANSCRIPT = :transcript
      UNREDACTED_TRANSCRIPT = :unredacted_transcript
      AUDIO = :audio
      UNREDACTED_AUDIO = :unredacted_audio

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

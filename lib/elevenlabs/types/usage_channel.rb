# frozen_string_literal: true

module Elevenlabs
  module Types
    module UsageChannel
      extend ::Elevenlabs::Internal::Types::Enum

      PHONE = :phone
      WEB_VOICE = :web_voice
      HUMAN_FIRST = :human_first
      CHAT_MESSAGE = :chat_message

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

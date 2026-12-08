# frozen_string_literal: true

module Elevenlabs
  module Types
    class ScribeInsufficientAudioActivityError < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::ScribeInsufficientAudioActivityErrorMessageType }, optional: false, nullable: false
      field :error, -> { String }, optional: false, nullable: false
      # Zero-based audio channel index, present on multichannel sessions.
      field :channel_index, -> { Integer }, optional: true, nullable: true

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

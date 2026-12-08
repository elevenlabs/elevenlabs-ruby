# frozen_string_literal: true

module Elevenlabs
  module Types
    class KeytermsUpdateRejected < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::KeytermsUpdateRejectedMessageType }, optional: true, nullable: false
      # Zero-based audio channel index, present on multichannel sessions.
      field :channel_index, -> { Integer }, optional: true, nullable: true
      field :reason, -> { ::Elevenlabs::Types::KeytermsUpdateRejectedReason }, optional: false, nullable: false
      field :detail, -> { String }, optional: false, nullable: false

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

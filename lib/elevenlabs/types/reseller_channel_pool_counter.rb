# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerChannelPoolCounter < ::Elevenlabs::Internal::Types::Model
      field :channels, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::UsageChannel] }, optional: false, nullable: false
      # Minutes, or messages for chat.
      field :units_used, -> { Float }, optional: false, nullable: false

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

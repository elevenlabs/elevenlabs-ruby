# frozen_string_literal: true

module Elevenlabs
  module Types
    class PodcastConversationModeData < ::Elevenlabs::Internal::Types::Model
      # The ID of the host voice.
      field :host_voice_id, -> { String }, optional: false, nullable: false
      # The ID of the guest voice.
      field :guest_voice_id, -> { String }, optional: false, nullable: false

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

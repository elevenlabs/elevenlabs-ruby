# frozen_string_literal: true

module Elevenlabs
  module Types
    class PodcastConversationMode < ::Elevenlabs::Internal::Types::Model
      # The type of podcast to create.
      field :type, -> { ::Elevenlabs::Types::PodcastConversationModeType }, optional: false, nullable: false
      field :conversation, -> { ::Elevenlabs::Types::PodcastConversationModeData }, optional: false, nullable: false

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

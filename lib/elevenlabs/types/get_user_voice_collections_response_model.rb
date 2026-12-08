# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetUserVoiceCollectionsResponseModel < ::Elevenlabs::Internal::Types::Model
      # The voice collections the caller can access, sorted by title.
      field :collections, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::UserVoiceCollectionResponseModel] }, optional: false, nullable: false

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

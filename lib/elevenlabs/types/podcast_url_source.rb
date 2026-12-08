# frozen_string_literal: true

module Elevenlabs
  module Types
    class PodcastURLSource < ::Elevenlabs::Internal::Types::Model
      # The type of source to create.
      field :type, -> { ::Elevenlabs::Types::PodcastURLSourceType }, optional: false, nullable: false
      # The URL to create the podcast from.
      field :url, -> { String }, optional: false, nullable: false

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

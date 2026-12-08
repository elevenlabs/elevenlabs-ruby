# frozen_string_literal: true

module Elevenlabs
  module Types
    # A media generation that has not finished yet.
    class MediaGenerationInProgressResponse < ::Elevenlabs::Internal::Types::Model
      # The unique identifier of the generation.
      field :id, -> { String }, optional: false, nullable: false
      # The lifecycle status of the generation. It ends at `completed` or `failed`.
      field :status, -> { ::Elevenlabs::Types::MediaGenerationInProgressResponseStatus }, optional: false, nullable: false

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

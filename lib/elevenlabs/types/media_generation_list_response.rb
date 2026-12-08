# frozen_string_literal: true

module Elevenlabs
  module Types
    # One page of the caller's generations, newest first.
    class MediaGenerationListResponse < ::Elevenlabs::Internal::Types::Model
      # The generations on this page, newest first. Each item has the same shape as the corresponding GET endpoint's response.
      field :generations, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::MediaGenerationResponse] }, optional: false, nullable: false
      # Pass as `cursor` to fetch the next page. `null` when there is no further page.
      field :next_cursor, -> { String }, optional: false, nullable: true
      # Whether more generations exist beyond this page.
      field :has_more, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

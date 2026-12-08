# frozen_string_literal: true

module Elevenlabs
  module Types
    class DubbingProjectListResponse < ::Elevenlabs::Internal::Types::Model
      # The page of dubbing projects the caller can access.
      field :projects, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DubbingProjectResponse] }, optional: false, nullable: false
      # Opaque cursor to pass back as `cursor` for the next page, or null when there are no more results.
      field :next_cursor, -> { String }, optional: true, nullable: true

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

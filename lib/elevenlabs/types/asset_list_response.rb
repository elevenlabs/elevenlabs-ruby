# frozen_string_literal: true

module Elevenlabs
  module Types
    # One page of the workspace's assets, most recently created first.
    class AssetListResponse < ::Elevenlabs::Internal::Types::Model
      # List of Asset objects.
      field :assets, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AssetResponse] }, optional: false, nullable: false
      # Pass as `cursor` to fetch the next page. `null` if there are no more results.
      field :next_cursor, -> { String }, optional: false, nullable: true
      # Whether there are more results to fetch.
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

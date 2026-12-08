# frozen_string_literal: true

module Elevenlabs
  module Types
    # An asset uploaded via the assets API.
    class StaticAssetReference < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::StaticAssetReferenceType }, optional: false, nullable: false
      # The ID of an asset uploaded via the assets API (`POST /v1/assets`), as returned in that response's `asset_id`.
      field :asset_id, -> { String }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # The public Asset object.
    class AssetResponse < ::Elevenlabs::Internal::Types::Model
      # Unique identifier for the asset.
      field :asset_id, -> { String }, optional: false, nullable: false
      # Display name of the asset.
      field :name, -> { String }, optional: false, nullable: false
      # MIME type of the uploaded file (e.g. `audio/mpeg`).
      field :mime_type, -> { String }, optional: false, nullable: false
      # Unix timestamp (seconds) the asset was created.
      field :created_at_unix, -> { Integer }, optional: false, nullable: false
      # Signed URL to fetch the asset's content. May be `null` if the asset has not finished processing. Do not rely on it being valid for more than 1 hour; fetch the asset again for a fresh URL.
      field :content_url, -> { String }, optional: false, nullable: true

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

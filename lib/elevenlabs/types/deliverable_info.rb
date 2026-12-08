# frozen_string_literal: true

module Elevenlabs
  module Types
    class DeliverableInfo < ::Elevenlabs::Internal::Types::Model
      # A time-limited URL to download the delivered file.
      field :signed_url, -> { String }, optional: false, nullable: false
      # The MIME type of the delivered file (e.g. 'video/mp4').
      field :content_type, -> { String }, optional: false, nullable: false
      # The name of the delivered file.
      field :name, -> { String }, optional: false, nullable: false
      # The version number of the deliverable.
      field :version, -> { Integer }, optional: true, nullable: false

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

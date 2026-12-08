# frozen_string_literal: true

module Elevenlabs
  module Types
    # OCSF URL object.
    #
    # Spec: https://schema.ocsf.io/1.6.0/objects/url
    class URLModel < ::Elevenlabs::Internal::Types::Model
      # Full URL string
      field :url_string, -> { String }, optional: true, nullable: true
      # URL scheme (e.g., https)
      field :scheme, -> { String }, optional: true, nullable: true
      # URL hostname
      field :hostname, -> { String }, optional: true, nullable: true
      # URL port
      field :port, -> { Integer }, optional: true, nullable: true
      # URL path
      field :path, -> { String }, optional: true, nullable: true
      # URL query string
      field :query_string, -> { String }, optional: true, nullable: true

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

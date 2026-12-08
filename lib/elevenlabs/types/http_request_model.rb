# frozen_string_literal: true

module Elevenlabs
  module Types
    # HTTP request details.
    #
    # Spec: https://schema.ocsf.io/1.6.0/objects/http_request
    class HTTPRequestModel < ::Elevenlabs::Internal::Types::Model
      # HTTP method (GET, POST, etc.)
      field :http_method, -> { String }, optional: false, nullable: false
      # OCSF URL object.
      #
      # Spec: https://schema.ocsf.io/1.6.0/objects/url
      field :url, -> { ::Elevenlabs::Types::URLModel }, optional: false, nullable: false
      # User agent string
      field :user_agent, -> { String }, optional: true, nullable: true
      # X-Forwarded-For header as a list
      field :x_forwarded_for, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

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

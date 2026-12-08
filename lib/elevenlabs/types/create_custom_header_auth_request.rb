# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateCustomHeaderAuthRequest < ::Elevenlabs::Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false
      field :auth_type, -> { ::Elevenlabs::Types::CreateCustomHeaderAuthRequestAuthType }, optional: true, nullable: false
      field :provider, -> { String }, optional: false, nullable: false
      # The name of the header to use for authentication (e.g., 'x-api-key')
      field :header_name, -> { String }, optional: false, nullable: false
      field :token, -> { String }, optional: false, nullable: false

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

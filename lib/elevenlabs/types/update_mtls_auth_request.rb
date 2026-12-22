# frozen_string_literal: true

module Elevenlabs
  module Types
    class UpdateMtlsAuthRequest < ::Elevenlabs::Internal::Types::Model
      field :auth_type, -> { ::Elevenlabs::Types::UpdateMtlsAuthRequestAuthType }, optional: true, nullable: false
      field :provider, -> { String }, optional: true, nullable: true
      field :client_certificate, -> { String }, optional: true, nullable: true
      field :client_key, -> { String }, optional: true, nullable: true
      field :ca_certificate, -> { String }, optional: true, nullable: true
      field :key_passphrase, -> { String }, optional: true, nullable: true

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

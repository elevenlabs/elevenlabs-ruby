# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetPhoneNumberInboundSipTrunkConfigResponseModel < ::Elevenlabs::Internal::Types::Model
      # List of IP addresses that are allowed to use the trunk. Each item in the list can be an individual IP address or a Classless Inter-Domain Routing notation representing a CIDR block.
      field :allowed_addresses, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # List of phone numbers that are allowed to use the trunk.
      field :allowed_numbers, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: true
      field :media_encryption, -> { ::Elevenlabs::Types::SipMediaEncryptionEnum }, optional: false, nullable: false
      # Whether authentication credentials are configured
      field :has_auth_credentials, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # SIP trunk username (if available)
      field :username, -> { String }, optional: true, nullable: true
      # Domains of remote SIP servers used to validate TLS certificates.
      field :remote_domains, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # Map of dynamic variable name to header name for attributes_to_headers
      field :attributes_to_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false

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

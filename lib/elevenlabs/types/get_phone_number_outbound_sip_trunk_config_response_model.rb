# frozen_string_literal: true

module Elevenlabs
  module Types
    # SIP Trunk configuration details for a phone number
    class GetPhoneNumberOutboundSipTrunkConfigResponseModel < ::Elevenlabs::Internal::Types::Model
      # Hostname or IP the SIP INVITE is sent to
      field :address, -> { String }, optional: false, nullable: false
      field :transport, -> { ::Elevenlabs::Types::SipTrunkTransportEnum }, optional: false, nullable: false
      field :media_encryption, -> { ::Elevenlabs::Types::SipMediaEncryptionEnum }, optional: false, nullable: false
      # SIP headers for INVITE request
      field :headers, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # Map of dynamic variable name to header name for attributes_to_headers
      field :attributes_to_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # Whether authentication credentials are configured
      field :has_auth_credentials, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # SIP trunk username (if available)
      field :username, -> { String }, optional: true, nullable: true
      # Whether a LiveKit SIP outbound trunk is configured
      field :has_outbound_trunk, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Media codecs that are offered in the SDP for outbound calls. If empty, all supported codecs are offered.
      field :enabled_codecs, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::MediaCodec] }, optional: true, nullable: false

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

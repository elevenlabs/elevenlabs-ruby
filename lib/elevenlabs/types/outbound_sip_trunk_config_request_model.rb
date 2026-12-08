# frozen_string_literal: true

module Elevenlabs
  module Types
    class OutboundSipTrunkConfigRequestModel < ::Elevenlabs::Internal::Types::Model
      # Hostname or IP the SIP INVITE is sent to.
      field :address, -> { String }, optional: false, nullable: false
      field :transport, -> { ::Elevenlabs::Types::SipTrunkTransportEnum }, optional: true, nullable: false
      field :media_encryption, -> { ::Elevenlabs::Types::SipMediaEncryptionEnum }, optional: true, nullable: false
      # SIP X-* headers for INVITE request. These headers are sent as-is and may help identify this call.
      field :headers, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # Map of dynamic variable name to header name for attributes_to_headers
      field :attributes_to_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # Optional digest authentication credentials (username/password). If not provided, ACL authentication is assumed.
      field :credentials, -> { ::Elevenlabs::Types::SipTrunkCredentialsRequestModel }, optional: true, nullable: false
      # Media codecs that should be offered in the SDP for outbound calls. If empty, all supported codecs are offered.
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

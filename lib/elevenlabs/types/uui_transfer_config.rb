# frozen_string_literal: true

module Elevenlabs
  module Types
    # User-to-User Information envelope for SIP REFER transfers (RFC 7433).
    #
    # Outbound payloads are hex-encoded (the only encoding RFC 7433 defines). The
    # protocol discriminator axis lets per-platform formats (Talkdesk, Genesys, ...)
    # be expressed by configuration rather than scattered transfer flags. Further
    # axes (ASCII encoding, header name, purpose/content parameters) can be added
    # here without touching the transfer model.
    class UuiTransferConfig < ::Elevenlabs::Internal::Types::Model
      # UUI payload to send on SIP REFER transfers. Supports inline dynamic variables and is hex-encoded at transfer time.
      field :data, -> { String }, optional: false, nullable: false
      # Optional one-octet protocol discriminator (two hex digits, e.g. '00'). Required by platforms such as Genesys Cloud, which otherwise strip the first octet of the payload. Leave unset for platforms like Talkdesk that expect a bare hex payload.
      field :protocol_discriminator, -> { String }, optional: true, nullable: true
      # How to attach protocol_discriminator. 'prefix' prepends the octet to the hex payload (User-to-User=XX<hex>;encoding=hex). 'pd_parameter' sends it as a separate parameter (User-to-User=<hex>;pd=XX;encoding=hex). Ignored when protocol_discriminator is unset.
      field :protocol_discriminator_mode, -> { ::Elevenlabs::Types::UuiTransferConfigProtocolDiscriminatorMode }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(data, 'data', max_length: 8192)
        ::Elevenlabs::Validator.validate_string!(protocol_discriminator, 'protocol_discriminator', pattern: /^[0-9A-Fa-f]{2}$/)
      end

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

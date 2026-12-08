# frozen_string_literal: true

module Elevenlabs
  module Types
    class SipColdReferTransferConfigOutput < ::Elevenlabs::Internal::Types::Model
      # Custom SIP headers to include when transferring the call. Each header can be either a static value or a dynamic variable reference.
      field :custom_sip_headers, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SipColdReferTransferConfigOutputCustomSipHeadersItem] }, optional: false, nullable: false
      field :transfer_destination, -> { ::Elevenlabs::Types::SipColdReferTransferConfigOutputTransferDestination }, optional: false, nullable: false
      field :type, -> { ::Elevenlabs::Types::SipColdReferTransferConfigOutputType }, optional: false, nullable: false
      # User-to-User Information (RFC 7433) attached to the REFER. Carries call context such as CRM identifiers or escalation reason across the transfer boundary.
      field :uui, -> { ::Elevenlabs::Types::UuiTransferConfig }, optional: false, nullable: false
      # Play a ringing tone on the original call leg while the REFER completes. Disable if the receiving SBC/contact center should not hear it; the caller then hears silence until the transfer completes.
      field :play_dialtone, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(custom_sip_headers, 'custom_sip_headers', max_items: 20)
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

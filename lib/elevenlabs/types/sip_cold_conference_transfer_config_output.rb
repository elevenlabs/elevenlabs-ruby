# frozen_string_literal: true

module Elevenlabs
  module Types
    class SipColdConferenceTransferConfigOutput < ::Elevenlabs::Internal::Types::Model
      # Custom SIP headers to include when transferring the call. Each header can be either a static value or a dynamic variable reference.
      field :custom_sip_headers, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SipColdConferenceTransferConfigOutputCustomSipHeadersItem] }, optional: false, nullable: false
      field :transfer_destination, -> { ::Elevenlabs::Types::SipColdConferenceTransferConfigOutputTransferDestination }, optional: false, nullable: false
      field :type, -> { ::Elevenlabs::Types::SipColdConferenceTransferConfigOutputType }, optional: false, nullable: false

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

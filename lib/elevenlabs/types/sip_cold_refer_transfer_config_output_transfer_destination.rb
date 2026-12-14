# frozen_string_literal: true

module Elevenlabs
  module Types
    module SipColdReferTransferConfigOutputTransferDestination
      extend ::Elevenlabs::Internal::Types::Union

      discriminant :type
      member -> { ::Elevenlabs::Types::PhoneDestinationOutput }, key: 'phone'
      member -> { ::Elevenlabs::Types::PhoneDynamicVariableDestinationOutput }, key: 'phone_dynamic_variable'
      member -> { ::Elevenlabs::Types::SipUriDestinationOutput }, key: 'sip_uri'
      member -> { ::Elevenlabs::Types::SipUriDynamicVariableDestinationOutput }, key: 'sip_uri_dynamic_variable'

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

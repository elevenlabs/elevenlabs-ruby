# frozen_string_literal: true

module Elevenlabs
  module Types
    module WorkflowPhoneNumberNodeModelOutputTransferDestination
      extend ::Elevenlabs::Internal::Types::Union

      discriminant :type
      member -> { ::Elevenlabs::Types::PhoneNumberTransferDestination }, key: 'phone'
      member -> { ::Elevenlabs::Types::PhoneNumberDynamicVariableTransferDestination }, key: 'phone_dynamic_variable'
      member -> { ::Elevenlabs::Types::SipUriTransferDestination }, key: 'sip_uri'
      member -> { ::Elevenlabs::Types::SipUriDynamicVariableTransferDestination }, key: 'sip_uri_dynamic_variable'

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

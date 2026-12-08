# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetPhoneNumberSipTrunkResponseModel < ::Elevenlabs::Internal::Types::Model
      # Phone number
      field :phone_number, -> { String }, optional: false, nullable: false
      # Label for the phone number
      field :label, -> { String }, optional: false, nullable: false
      # This field is deprecated and will be removed in the future. Whether this phone number supports inbound calls
      field :supports_inbound, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # This field is deprecated and will be removed in the future. Whether this phone number supports outbound calls
      field :supports_outbound, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The ID of the phone number
      field :phone_number_id, -> { String }, optional: false, nullable: false
      # The agent that is assigned to the phone number
      field :assigned_agent, -> { ::Elevenlabs::Types::PhoneNumberAgentInfo }, optional: true, nullable: false
      # Phone provider
      field :provider, -> { ::Elevenlabs::Types::GetPhoneNumberSipTrunkResponseModelProvider }, optional: true, nullable: false
      field :provider_config, -> { ::Elevenlabs::Types::GetPhoneNumberOutboundSipTrunkConfigResponseModel }, optional: true, nullable: true
      # Configuration of the Outbound SIP trunk - if configured.
      field :outbound_trunk, -> { ::Elevenlabs::Types::GetPhoneNumberOutboundSipTrunkConfigResponseModel }, optional: true, nullable: false
      # Configuration of the Inbound SIP trunk - if configured.
      field :inbound_trunk, -> { ::Elevenlabs::Types::GetPhoneNumberInboundSipTrunkConfigResponseModel }, optional: true, nullable: true
      field :livekit_stack, -> { ::Elevenlabs::Types::LivekitStackType }, optional: false, nullable: false
      # Whether to store SIP messages for this phone number.
      field :store_sip_messages, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

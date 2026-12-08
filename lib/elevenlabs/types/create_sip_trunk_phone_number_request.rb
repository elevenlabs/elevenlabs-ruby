# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateSipTrunkPhoneNumberRequest < ::Elevenlabs::Internal::Types::Model
      # Phone number
      field :phone_number, -> { String }, optional: false, nullable: false
      # Label for the phone number
      field :label, -> { String }, optional: false, nullable: false
      # This field is deprecated and will be removed in the future. Whether this phone number supports inbound calls
      field :supports_inbound, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # This field is deprecated and will be removed in the future. Whether this phone number supports outbound calls
      field :supports_outbound, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :provider, -> { ::Elevenlabs::Types::CreateSipTrunkPhoneNumberRequestProvider }, optional: true, nullable: false
      # Agent ID to assign the phone number to
      field :agent_id, -> { String }, optional: true, nullable: true
      field :inbound_trunk_config, -> { ::Elevenlabs::Types::InboundSipTrunkConfigRequestModel }, optional: true, nullable: true
      field :outbound_trunk_config, -> { ::Elevenlabs::Types::OutboundSipTrunkConfigRequestModel }, optional: true, nullable: true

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

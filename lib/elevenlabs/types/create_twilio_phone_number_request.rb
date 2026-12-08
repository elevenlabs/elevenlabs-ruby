# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateTwilioPhoneNumberRequest < ::Elevenlabs::Internal::Types::Model
      # Phone number
      field :phone_number, -> { String }, optional: false, nullable: false
      # Label for the phone number
      field :label, -> { String }, optional: false, nullable: false
      # This field is deprecated and will be removed in the future. Whether this phone number supports inbound calls
      field :supports_inbound, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # This field is deprecated and will be removed in the future. Whether this phone number supports outbound calls
      field :supports_outbound, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :provider, -> { ::Elevenlabs::Types::CreateTwilioPhoneNumberRequestProvider }, optional: true, nullable: false
      # Agent ID to assign the phone number to
      field :agent_id, -> { String }, optional: true, nullable: true
      # Twilio Account SID (starts with `AC`) or API Key SID (starts with `SK`)
      field :sid, -> { String }, optional: false, nullable: false
      # Secret paired with `sid`: the Account Auth Token for an Account SID, or the API Key Secret for an API Key SID
      field :token, -> { String }, optional: false, nullable: false
      # Twilio Account Auth Token, required for API Key imports to validate inbound webhook signatures
      field :account_auth_token, -> { String }, optional: true, nullable: true
      # Twilio Additional Region Configuration
      field :region_config, -> { ::Elevenlabs::Types::RegionConfigRequest }, optional: true, nullable: true
      # Route inbound SMS to ElevenLabs. On by default; set to false to skip SMS configuration for numbers that don't support it.
      field :enable_sms, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

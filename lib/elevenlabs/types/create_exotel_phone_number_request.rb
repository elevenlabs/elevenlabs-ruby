# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateExotelPhoneNumberRequest < ::Elevenlabs::Internal::Types::Model
      # Phone number
      field :phone_number, -> { String }, optional: false, nullable: false
      # Label for the phone number
      field :label, -> { String }, optional: false, nullable: false
      # This field is deprecated and will be removed in the future. Whether this phone number supports inbound calls
      field :supports_inbound, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # This field is deprecated and will be removed in the future. Whether this phone number supports outbound calls
      field :supports_outbound, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :provider, -> { ::Elevenlabs::Types::CreateExotelPhoneNumberRequestProvider }, optional: true, nullable: false
      # Agent ID to assign the phone number to
      field :agent_id, -> { String }, optional: true, nullable: true
      # Exotel Account SID
      field :account_sid, -> { String }, optional: false, nullable: false
      # Exotel API Key
      field :api_key, -> { String }, optional: false, nullable: false
      # Exotel API Token
      field :api_token, -> { String }, optional: false, nullable: false
      field :api_subdomain, -> { ::Elevenlabs::Types::ExotelAPISubdomain }, optional: false, nullable: false
      # Exotel applet identifier used in Calls/connect
      field :app_id, -> { String }, optional: false, nullable: false
      # Optional full applet URL override. Defaults to Exotel start_voice URL derived from account SID and app ID.
      field :applet_url, -> { String }, optional: true, nullable: true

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

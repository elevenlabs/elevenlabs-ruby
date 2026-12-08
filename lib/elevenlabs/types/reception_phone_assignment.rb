# frozen_string_literal: true

module Elevenlabs
  module Types
    # A phone number held by the workspace.
    class ReceptionPhoneAssignment < ::Elevenlabs::Internal::Types::Model
      # Phone number in E.164 format.
      field :phone_number, -> { String }, optional: true, nullable: true
      # True when the phone is bring-your-own: registered by the workspace using their own telephony provider (Twilio credentials or SIP trunk). BYO phones are never part of the shared pool, do not count against the plan's phone number limit, and are deleted (rather than returned to the pool) on release.
      field :is_byo, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # How calls to the number reach ElevenLabs: through Twilio or a SIP trunk.
      field :provider, -> { ::Elevenlabs::Types::ReceptionPhoneProvider }, optional: true, nullable: false
      # US/Canada NANP area code (NPA) as an integer.
      field :nanp_area_code, -> { Integer }, optional: true, nullable: false
      # The receptionist that answers this number. Null when the workspace holds the number but no receptionist answers it yet.
      field :customer_facing_agent_id, -> { String }, optional: true, nullable: true
      # Unix timestamp when this number was deactivated; it is released 14 days later. Null when active.
      field :deactivated_at_unix, -> { Integer }, optional: true, nullable: true
      # Why this number was deactivated. Null when active.
      field :deactivation_reason, -> { ::Elevenlabs::Types::ReceptionPhoneAssignmentDeactivationReason }, optional: true, nullable: true
      # Null for numbers that need no paperwork. `held` while the workspace's own application is under review, `approved` once it passed and the number is fully usable.
      field :regulatory_status, -> { ::Elevenlabs::Types::ReceptionPhoneRegulatoryStatus }, optional: true, nullable: true
      # The regulated number type this number was issued as. Null for numbers that need no paperwork.
      field :regulatory_number_type, -> { ::Elevenlabs::Types::ApplicationNumberType }, optional: true, nullable: true
      # ISO country the regulated number was issued in. Null for numbers that need no paperwork.
      field :regulatory_country, -> { String }, optional: true, nullable: true
      # The phone number assignment's ID.
      field :id, -> { String }, optional: false, nullable: false
      # Unix timestamp (seconds since epoch)
      field :created_at_unix, -> { Integer }, optional: true, nullable: false
      # Unix timestamp (seconds since epoch)
      field :updated_at_unix, -> { Integer }, optional: true, nullable: false
      # Whether the number is active; false during the 14 days before a deactivated number is released.
      field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether inbound calls from the public may reach the receptionist.
      field :accepts_public_calls, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

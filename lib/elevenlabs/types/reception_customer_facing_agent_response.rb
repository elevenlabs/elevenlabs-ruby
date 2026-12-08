# frozen_string_literal: true

module Elevenlabs
  module Types
    # A receptionist.
    class ReceptionCustomerFacingAgentResponse < ::Elevenlabs::Internal::Types::Model
      # ID of the ElevenLabs agent behind this receptionist.
      field :agent_id, -> { String }, optional: true, nullable: false
      field :config, -> { ::Elevenlabs::Types::ReceptionCustomerFacingConfigOutput }, optional: true, nullable: false
      # Unix timestamp when this receptionist was deactivated. None when active.
      field :deactivated_at_unix, -> { Integer }, optional: true, nullable: true
      # Why this receptionist was deactivated. None when active.
      field :deactivation_reason, -> { ::Elevenlabs::Types::ReceptionCustomerFacingAgentDeactivationReason }, optional: true, nullable: true
      # Display name of the receptionist.
      field :name, -> { String }, optional: true, nullable: false
      # False when the receptionist's underlying agent was deleted; it cannot take calls until it is set up again.
      field :agent_exists, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether this receptionist can configure and use transfer rules.
      field :is_transfer_allowed, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # How the website widget looks. Null when the agent is missing. Unset labels follow the receptionist's language.
      field :widget, -> { ::Elevenlabs::Types::ReceptionWidgetAppearance }, optional: true, nullable: true
      # Whether the receptionist is active. Inactive receptionists take no live calls.
      field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

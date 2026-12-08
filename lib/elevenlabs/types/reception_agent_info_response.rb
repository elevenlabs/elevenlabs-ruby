# frozen_string_literal: true

module Elevenlabs
  module Types
    # The business profile, with the current time in the business's timezone.
    class ReceptionAgentInfoResponse < ::Elevenlabs::Internal::Types::Model
      # Name of the business.
      field :business_name, -> { String }, optional: true, nullable: false
      # ISO 3166-1 alpha-2 country code where the business is based (e.g. 'US', 'PL', 'DE').
      field :business_country, -> { String }, optional: true, nullable: true
      # What the business does, given to the receptionist.
      field :business_description, -> { String }, optional: true, nullable: false
      # IANA timezone of the business.
      field :timezone, -> { String }, optional: true, nullable: false
      # Currency code for all prices (ISO 4217)
      field :currency, -> { ::Elevenlabs::Types::ReceptionAgentInfoResponseCurrency }, optional: true, nullable: false
      field :operating_hours, -> { ::Elevenlabs::Types::WorkingHours }, optional: true, nullable: false
      # Ambient sound played while any receptionist runs a tool (e.g. checking availability or looking up a client), filling the silence callers would otherwise hear. One sound for the whole workspace, because custom webhook and MCP tools are shared by every receptionist. Off when null.
      field :tool_call_sound, -> { ::Elevenlabs::Types::ToolCallSoundType }, optional: true, nullable: false
      # ID of the business profile.
      field :id, -> { String }, optional: false, nullable: false
      # When the business profile was created, as a Unix timestamp in seconds.
      field :created_at_unix, -> { Integer }, optional: false, nullable: false
      # When the business profile was last updated, as a Unix timestamp in seconds.
      field :updated_at_unix, -> { Integer }, optional: false, nullable: false
      field :workspace_now, -> { ::Elevenlabs::Types::WorkspaceNow }, optional: true, nullable: false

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

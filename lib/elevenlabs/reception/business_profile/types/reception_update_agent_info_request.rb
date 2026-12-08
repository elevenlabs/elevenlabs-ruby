# frozen_string_literal: true

module Elevenlabs
  module Reception
    module BusinessProfile
      module Types
        # Fields to change on the business profile.
        class ReceptionUpdateAgentInfoRequest < ::Elevenlabs::Internal::Types::Model
          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          # Name of the business.
          field :business_name, -> { String }, optional: true, nullable: false
          # ISO 3166-1 alpha-2 country code where the business is based (e.g. 'US', 'PL', 'DE').
          field :business_country, -> { String }, optional: true, nullable: true
          # What the business does, given to the receptionist.
          field :business_description, -> { String }, optional: true, nullable: false
          # IANA timezone of the business.
          field :timezone, -> { String }, optional: true, nullable: false
          # Currency code for all prices (ISO 4217)
          field :currency, -> { ::Elevenlabs::Reception::BusinessProfile::Types::ReceptionUpdateAgentInfoRequestCurrency }, optional: true, nullable: false
          field :operating_hours, -> { ::Elevenlabs::Types::WorkingHours }, optional: true, nullable: false
          # Ambient sound played while any receptionist runs a tool (e.g. checking availability or looking up a client), filling the silence callers would otherwise hear. One sound for the whole workspace, because custom webhook and MCP tools are shared by every receptionist. Off when null.
          field :tool_call_sound, -> { ::Elevenlabs::Types::ToolCallSoundType }, optional: true, nullable: false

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
  end
end

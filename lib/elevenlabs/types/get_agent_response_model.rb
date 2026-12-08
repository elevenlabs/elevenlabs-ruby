# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetAgentResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the agent
      field :agent_id, -> { String }, optional: false, nullable: false
      # The name of the agent
      field :name, -> { String }, optional: false, nullable: false
      field :conversation_config, -> { ::Elevenlabs::Types::ConversationalConfig }, optional: false, nullable: false
      field :metadata, -> { ::Elevenlabs::Types::AgentMetadataResponseModel }, optional: false, nullable: false
      field :platform_settings, -> { ::Elevenlabs::Types::AgentPlatformSettingsResponseModel }, optional: true, nullable: false
      # The phone numbers of the agent
      field :phone_numbers, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::GetAgentResponseModelPhoneNumbersItem] }, optional: true, nullable: false
      # WhatsApp accounts assigned to the agent
      field :whatsapp_accounts, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::GetWhatsAppAccountResponse] }, optional: true, nullable: false
      field :workflow, -> { ::Elevenlabs::Types::AgentWorkflowResponseModel }, optional: true, nullable: false
      # The access information of the agent for the user
      field :access_info, -> { ::Elevenlabs::Types::ResourceAccessInfo }, optional: true, nullable: false
      # Agent tags used to categorize the agent
      field :tags, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # The ID of the version the agent is on
      field :version_id, -> { String }, optional: true, nullable: true
      # The ID of the branch the agent is on
      field :branch_id, -> { String }, optional: true, nullable: true
      # The ID of the main branch for this agent
      field :main_branch_id, -> { String }, optional: true, nullable: true
      # Procedures keyed by procedure_id.
      field :procedures, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::ProcedureRefResponseModel] }, optional: true, nullable: false
      # URL of the default hold tone played to queued callers when no custom hold audio is uploaded, so the dashboard can preview it.
      field :default_hold_audio_url, -> { String }, optional: true, nullable: false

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

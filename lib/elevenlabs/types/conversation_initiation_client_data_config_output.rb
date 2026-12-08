# frozen_string_literal: true

module Elevenlabs
  module Types
    class ConversationInitiationClientDataConfigOutput < ::Elevenlabs::Internal::Types::Model
      field :conversation_config_override, -> { ::Elevenlabs::Types::ConversationConfigClientOverrideConfigOutput }, optional: true, nullable: false
      # Whether to include custom LLM extra body
      field :custom_llm_extra_body, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to enable conversation initiation client data from webhooks
      field :enable_conversation_initiation_client_data_from_webhook, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether clients may pass starting_workflow_node_id in initiation client data; if false, sending it fails conversation start.
      field :enable_starting_workflow_node_id_from_client, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether clients may pass procedure_ids and start_procedure_ids in initiation client data. procedure_ids selects which of the agent's procedures are available. start_procedure_ids starts free-form procedures when the conversation starts. If false, sending either field fails conversation start.
      field :enable_procedure_ids_from_client, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

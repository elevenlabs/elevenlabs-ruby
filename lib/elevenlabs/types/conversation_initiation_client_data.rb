# frozen_string_literal: true

module Elevenlabs
  module Types
    class ConversationInitiationClientData < ::Elevenlabs::Internal::Types::Model
      field :conversation_config_override, -> { ::Elevenlabs::Types::ConversationInitiationClientDataConversationConfigOverride }, optional: true, nullable: false
      field :custom_llm_extra_body, -> { Object }, optional: true, nullable: false
      # ID of the end user participating in this conversation (for agent owner's user identification)
      field :user_id, -> { String }, optional: true, nullable: false
      # Information about the source of conversation initiation
      field :source_info, -> { ::Elevenlabs::Types::ConversationInitiationClientDataSourceInfo }, optional: true, nullable: false
      # ID of the agent branch to use for this conversation
      field :branch_id, -> { String }, optional: true, nullable: false
      # Environment to use for resolving environment variables
      field :environment, -> { String }, optional: true, nullable: false
      # If set, start the workflow at this node id instead of the default entry
      field :starting_workflow_node_id, -> { String }, optional: true, nullable: false
      # If set, only these procedures are available to the starting agent. Each ID must be attached to that agent; unknown IDs fail conversation start. An empty list disables all of that agent's procedures. Not applied after an agent transfer. Requires enable_procedure_ids_from_client.
      field :procedure_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # If set, these free-form procedures start when the conversation starts. Accepts at most five IDs. Each ID must be available after procedure_ids is applied. Unknown IDs and structured procedures fail conversation start. Requires enable_procedure_ids_from_client.
      field :start_procedure_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      field :dynamic_variables, -> { Object }, optional: true, nullable: false
      field :type, -> { ::Elevenlabs::Types::ConversationInitiationClientDataType }, optional: true, nullable: false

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

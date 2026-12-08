# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Types
      class UpdateAgentRequest < ::Elevenlabs::Internal::Types::Model
        # The id of an agent. This is returned on agent creation.
        field :agent_id, -> { String }, optional: false, nullable: false
        # Deprecated: all agents are versioned. This parameter is ignored.
        field :enable_versioning_if_not_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # The ID of the branch to use
        field :branch_id, -> { String }, optional: true, nullable: true
        # Whether to include the workflow nodes and edges generated from structured procedures. When false, the workflow contains only authored elements.
        field :include_procedure_generated_workflow_elements, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        field :conversation_config, -> { ::Elevenlabs::Types::ConversationalConfig }, optional: true, nullable: false
        field :platform_settings, -> { ::Elevenlabs::Types::AgentPlatformSettingsRequestModel }, optional: true, nullable: false
        field :workflow, -> { ::Elevenlabs::Types::AgentWorkflowRequestModel }, optional: true, nullable: false
        # A name to make the agent easier to find
        field :name, -> { String }, optional: true, nullable: true
        # Tags to help classify and filter the agent
        field :tags, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
        # Description for this version when publishing changes (only applicable for versioned agents)
        field :version_description, -> { String }, optional: true, nullable: true
        # Procedure versions to publish, keyed by procedure_id. When provided, this map replaces the procedures from the current draft or branch tip. When omitted or null, unpublished procedure edits are used if present; otherwise, the branch tip's procedures are retained. Pass an empty object to remove all procedures.
        field :procedures, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::ProcedureVersionRef] }, optional: true, nullable: true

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowStandaloneAgentNodeModelOutput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::WorkflowStandaloneAgentNodeModelOutputType }, optional: false, nullable: false
      # Human-readable label for the node used throughout the UI.
      field :label, -> { String }, optional: false, nullable: true
      field :position, -> { ::Elevenlabs::Types::PositionOutput }, optional: false, nullable: false
      # The ids of outgoing edges in the order they should be evaluated.
      field :edge_order, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # The ID of the agent to transfer the conversation to. None means transfer within the current agent.
      field :agent_id, -> { String }, optional: false, nullable: true
      # Optional branch ID for the target agent. None follows the target agent's traffic deployment, or uses its main branch when node_id is set.
      field :branch_id, -> { String }, optional: false, nullable: true
      # Optional target node ID in the destination agent's workflow. When set, the transfer starts at this node instead of the default entry node.
      field :node_id, -> { String }, optional: false, nullable: true
      # Artificial delay in milliseconds applied before transferring the conversation.
      field :delay_ms, -> { Integer }, optional: false, nullable: false
      # Optional message sent to the user before the transfer is initiated.
      field :transfer_message, -> { String }, optional: false, nullable: true
      # Whether to enable the transferred agent to send its configured first message after the transfer.
      field :enable_transferred_agent_first_message, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Defines whether TTS client overrides should be carried over to the transferred agent.
      field :preserve_client_tts_overrides, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Defines whether the base voice, TTS model and voice settings should be carried over to the transferred agent.
      field :preserve_voice_settings, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(node_id, 'node_id', min_length: 1)
      end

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class UnitTestWorkflowNodeTransitionEvaluationNodeID < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::UnitTestWorkflowNodeTransitionEvaluationNodeIDType }, optional: true, nullable: false
      # The ID of the agent whose workflow contains the target node.
      field :agent_id, -> { String }, optional: false, nullable: false
      # The ID of the workflow node that the agent should transition to.
      field :target_node_id, -> { String }, optional: false, nullable: false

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

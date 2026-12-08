# frozen_string_literal: true

module Elevenlabs
  module Types
    class UnitTestToolCallEvaluationModelOutput < ::Elevenlabs::Internal::Types::Model
      # Parameters to evaluate for the agent's tool call. If empty, the tool call parameters are not evaluated.
      field :parameters, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::UnitTestToolCallParameter] }, optional: true, nullable: false
      # The tool to evaluate a call against.
      field :referenced_tool, -> { ::Elevenlabs::Types::ReferencedToolCommonModel }, optional: true, nullable: false
      # Whether to verify that the tool was NOT called.
      field :verify_absence, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Configuration for testing workflow node transitions. When set, the test will verify the agent transitions to the specified workflow node.
      field :workflow_node_transition, -> { ::Elevenlabs::Types::UnitTestWorkflowNodeTransitionEvaluationNodeID }, optional: true, nullable: false
      # Evaluate guardrails triggered by the generated agent turn.
      field :guardrail_trigger, -> { ::Elevenlabs::Types::UnitTestGuardrailTriggerEvaluationModel }, optional: true, nullable: false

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

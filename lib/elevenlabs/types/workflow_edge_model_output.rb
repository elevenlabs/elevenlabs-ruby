# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowEdgeModelOutput < ::Elevenlabs::Internal::Types::Model
      # ID of the source node.
      field :source, -> { String }, optional: false, nullable: false
      # ID of the target node.
      field :target, -> { String }, optional: false, nullable: false
      # Condition that must be met for the edge to be traversed in the forward direction (source to target).
      field :forward_condition, -> { ::Elevenlabs::Types::WorkflowEdgeModelOutputForwardCondition }, optional: false, nullable: true
      # Condition that must be met for the edge to be traversed in the backward direction (target to source).
      field :backward_condition, -> { ::Elevenlabs::Types::WorkflowEdgeModelOutputBackwardCondition }, optional: false, nullable: true
      # Points the edge is routed through between its source and target, in order. Layout only, no effect on execution.
      field :reroutes, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::PositionOutput] }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowEndNodeModelInput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::WorkflowEndNodeModelInputType }, optional: true, nullable: false
      # Human-readable label for the node used throughout the UI.
      field :label, -> { String }, optional: true, nullable: true
      field :position, -> { ::Elevenlabs::Types::PositionInput }, optional: true, nullable: false
      # The ids of outgoing edges in the order they should be evaluated.
      field :edge_order, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Whether reaching an End node completes successfully or fails.
      field :outcome, -> { ::Elevenlabs::Types::WorkflowEndNodeOutcome }, optional: true, nullable: false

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

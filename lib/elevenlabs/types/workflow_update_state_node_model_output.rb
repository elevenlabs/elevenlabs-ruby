# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowUpdateStateNodeModelOutput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::WorkflowUpdateStateNodeModelOutputType }, optional: false, nullable: false
      # Human-readable label for the node used throughout the UI.
      field :label, -> { String }, optional: false, nullable: true
      field :position, -> { ::Elevenlabs::Types::PositionOutput }, optional: false, nullable: false
      # The ids of outgoing edges in the order they should be evaluated.
      field :edge_order, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # State updates applied when the workflow reaches this node. A node accepts at most 50 updates.
      field :updates, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::WorkflowStateUpdateOutput] }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(updates, 'updates', max_items: 50)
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

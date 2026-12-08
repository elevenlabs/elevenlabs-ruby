# frozen_string_literal: true

module Elevenlabs
  module Types
    # Starts one procedure when the workflow reaches it.
    #
    # A freeform procedure is injected and traversal continues along the node's
    # outgoing edges in the same turn. A structured procedure transfers into its
    # compiled island with this node as the return node; when it ends, the
    # workflow runner hosts this node and evaluates its outgoing edges.
    class WorkflowStartProcedureNodeModelOutput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::WorkflowStartProcedureNodeModelOutputType }, optional: false, nullable: false
      # Human-readable label for the node used throughout the UI.
      field :label, -> { String }, optional: false, nullable: true
      field :position, -> { ::Elevenlabs::Types::PositionOutput }, optional: false, nullable: false
      # The ids of outgoing edges in the order they should be evaluated.
      field :edge_order, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # ID of the procedure to start when the workflow reaches this node.
      field :procedure_id, -> { String }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(procedure_id, 'procedure_id', min_length: 1)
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

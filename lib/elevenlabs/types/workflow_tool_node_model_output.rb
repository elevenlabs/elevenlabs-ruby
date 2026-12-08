# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowToolNodeModelOutput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::WorkflowToolNodeModelOutputType }, optional: false, nullable: false
      # Human-readable label for the node used throughout the UI.
      field :label, -> { String }, optional: false, nullable: true
      field :position, -> { ::Elevenlabs::Types::PositionOutput }, optional: false, nullable: false
      # The ids of outgoing edges in the order they should be evaluated.
      field :edge_order, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # List of tools to execute in parallel. The entire node is considered successful if all tools are executed successfully.
      field :tools, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::WorkflowToolLocator] }, optional: false, nullable: false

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

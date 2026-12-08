# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowToolNodeModelInput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::WorkflowToolNodeModelInputType }, optional: true, nullable: false
      # Human-readable label for the node used throughout the UI.
      field :label, -> { String }, optional: true, nullable: true
      field :position, -> { ::Elevenlabs::Types::PositionInput }, optional: true, nullable: false
      # The ids of outgoing edges in the order they should be evaluated.
      field :edge_order, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # List of tools to execute in parallel. The entire node is considered successful if all tools are executed successfully.
      field :tools, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::WorkflowToolLocator] }, optional: true, nullable: false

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

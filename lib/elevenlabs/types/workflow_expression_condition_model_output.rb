# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowExpressionConditionModelOutput < ::Elevenlabs::Internal::Types::Model
      # Optional human-readable label for the condition used throughout the UI.
      field :label, -> { String }, optional: false, nullable: true
      field :type, -> { ::Elevenlabs::Types::WorkflowExpressionConditionModelOutputType }, optional: false, nullable: false
      field :expression, -> { ::Elevenlabs::Types::AstNodeOutput }, optional: false, nullable: false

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

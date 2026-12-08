# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowStateUpdateOutput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::WorkflowStateUpdateOutputType }, optional: false, nullable: false
      # Name of the dynamic variable to assign.
      field :variable_name, -> { String }, optional: false, nullable: false
      field :expression, -> { ::Elevenlabs::Types::AstNodeOutput }, optional: false, nullable: false
      # When false, the LLM may omit the values this update relies on. The update is then skipped and the variable keeps its current value.
      field :required, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # For the escalate system tool in a simulation, `is_error` picks the outcome
    # (false: handed over, true: failed) and `mock_result` is ignored. An exact
    # condition on `escalation_rule` limits the mock to that rule.
    class ToolResponseMockConfigOutput < ::Elevenlabs::Internal::Types::Model
      # If the list is empty, the mock will always activate.
      field :parameter_conditions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::UnitTestToolCallParameter] }, optional: true, nullable: false
      # The return value the LLM sees when this mock is active.
      field :mock_result, -> { String }, optional: false, nullable: false
      # If true, the mock result is surfaced to the LLM as a tool error rather than a successful result.
      field :is_error, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

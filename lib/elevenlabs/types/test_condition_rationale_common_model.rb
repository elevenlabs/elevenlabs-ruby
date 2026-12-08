# frozen_string_literal: true

module Elevenlabs
  module Types
    # Structured rationale for test condition results containing individual failure/success reasons.
    class TestConditionRationaleCommonModel < ::Elevenlabs::Internal::Types::Model
      # List of individual parameter evaluation messages or reasons
      field :messages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # High-level summary of the evaluation result
      field :summary, -> { String }, optional: true, nullable: false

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

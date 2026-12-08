# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkflowResultConditionModelInput < ::Elevenlabs::Internal::Types::Model
      # Optional human-readable label for the condition used throughout the UI.
      field :label, -> { String }, optional: true, nullable: true
      field :type, -> { ::Elevenlabs::Types::WorkflowResultConditionModelInputType }, optional: true, nullable: false
      # Whether all tools in the previously executed tool node were executed successfully.
      field :successful, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

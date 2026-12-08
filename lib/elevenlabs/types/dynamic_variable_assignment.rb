# frozen_string_literal: true

module Elevenlabs
  module Types
    # Configuration for extracting values from tool responses and assigning them to dynamic variables.
    class DynamicVariableAssignment < ::Elevenlabs::Internal::Types::Model
      # The source to extract the value from. Currently only 'response' is supported.
      field :source, -> { ::Elevenlabs::Types::DynamicVariableAssignmentSource }, optional: true, nullable: false
      # The name of the dynamic variable to assign the extracted value to
      field :dynamic_variable, -> { String }, optional: false, nullable: false
      # Dot notation path to extract the value from the source (e.g., 'user.name' or 'data.0.id')
      field :value_path, -> { String }, optional: false, nullable: false
      # If true, this assignment's value will be removed from the tool response before sending to the LLM and transcript, but still processed for variable assignment.
      field :sanitize, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # If true, non-scalar values (lists, objects) extracted from the tool response are stored as their native type instead of being stringified to JSON. Enable this to use extracted arrays directly as list dynamic variables.
      field :preserve_native_type, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class AllowedValues < ::Elevenlabs::Internal::Types::Model
      # Name of a dynamic variable that must resolve to a single permitted value, e.g. "ws_alpha", or a JSON array of permitted values, e.g. ["ws_alpha", "ws_beta"]. System variables work only if they resolve to a value or a list.
      field :dynamic_variable, -> { String }, optional: false, nullable: false
      # If true, the guard applies only when the dynamic variable is set; when it is missing, the LLM-provided value is accepted. If false, a missing variable rejects the call.
      field :skip_if_missing, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(dynamic_variable, 'dynamic_variable', min_length: 1)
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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # Custom SIP header for phone transfers with a dynamic variable reference.
    # The value is a variable name that will be resolved at runtime.
    # Value is not validated here since it will be substituted with actual value later.
    class CustomSipHeaderWithDynamicVariable < ::Elevenlabs::Internal::Types::Model
      # The dynamic variable name to resolve
      field :value, -> { String }, optional: false, nullable: false
      field :type, -> { ::Elevenlabs::Types::CustomSipHeaderWithDynamicVariableType }, optional: false, nullable: false
      # The SIP header name (e.g., 'X-Customer-ID')
      field :key, -> { String }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(value, 'value', min_length: 1)
        ::Elevenlabs::Validator.validate_string!(key, 'key', min_length: 1, max_length: 64, pattern: /^[A-Za-z0-9]+(-[A-Za-z0-9]+)*$/)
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

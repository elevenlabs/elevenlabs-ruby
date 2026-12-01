# frozen_string_literal: true

module Elevenlabs
  module Types
    class IdentityPolicyOutput < ::Elevenlabs::Internal::Types::Model
      field :rules, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::IdentityPolicyRule] }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(rules, 'rules', min_items: 1)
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

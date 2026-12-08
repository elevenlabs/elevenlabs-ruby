# frozen_string_literal: true

module Elevenlabs
  module Types
    class SipURIDynamicVariableDestinationOutput < ::Elevenlabs::Internal::Types::Model
      # Phone number, SIP URI, or the dynamic variable name that resolves to one.
      field :destination, -> { String }, optional: false, nullable: false
      field :type, -> { ::Elevenlabs::Types::SipURIDynamicVariableDestinationOutputType }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(destination, 'destination', min_length: 1)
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

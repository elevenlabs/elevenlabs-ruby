# frozen_string_literal: true

module Elevenlabs
  module Types
    class InitAck < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::InitAckType }, optional: false, nullable: false
      # Authentication scheme the Speech Engine server used to verify the inbound WebSocket upgrade ('ml-dsa-44', 'hs256', or 'none').
      field :auth_scheme, -> { ::Elevenlabs::Types::InitAckAuthScheme }, optional: false, nullable: false
      # Optional name of the SDK or integration hosting the Speech Engine server.
      field :sdk_name, -> { String }, optional: true, nullable: false
      # Optional version of the SDK hosting the Speech Engine server.
      field :sdk_version, -> { String }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(sdk_name, 'sdk_name', max_length: 128)
        ::Elevenlabs::Validator.validate_string!(sdk_version, 'sdk_version', max_length: 64)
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

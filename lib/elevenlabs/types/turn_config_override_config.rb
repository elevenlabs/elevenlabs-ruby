# frozen_string_literal: true

module Elevenlabs
  module Types
    class TurnConfigOverrideConfig < ::Elevenlabs::Internal::Types::Model
      field :soft_timeout_config, -> { ::Elevenlabs::Types::SoftTimeoutConfigOverrideConfig }, optional: true, nullable: false
      # Whether to allow overriding the noisy_environment_message field.
      field :noisy_environment_message, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

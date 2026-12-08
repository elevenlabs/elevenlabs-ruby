# frozen_string_literal: true

module Elevenlabs
  module Types
    # References an environment variable of type 'auth_connection' by label.
    # At runtime, resolves to the auth connection for the current environment,
    # falling back to the default environment.
    class EnvironmentAuthConnectionLocator < ::Elevenlabs::Internal::Types::Model
      field :env_var_label, -> { String }, optional: false, nullable: false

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

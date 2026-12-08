# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateAuthConnectionEnvironmentVariableRequest < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::CreateAuthConnectionEnvironmentVariableRequestType }, optional: false, nullable: false
      # Unique label for the environment variable.
      field :label, -> { String }, optional: false, nullable: false
      # Environment-specific auth connection references. Must include 'production' key.
      field :values, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::EnvironmentVariableAuthConnectionValueRequest] }, optional: false, nullable: false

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

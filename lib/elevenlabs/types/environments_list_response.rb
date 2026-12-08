# frozen_string_literal: true

module Elevenlabs
  module Types
    class EnvironmentsListResponse < ::Elevenlabs::Internal::Types::Model
      # All workspace environments, 'production' first. Variables without a value for an environment fall back to their production value.
      field :environments, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::EnvironmentResponse] }, optional: false, nullable: false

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

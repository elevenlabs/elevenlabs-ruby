# frozen_string_literal: true

module Elevenlabs
  module Types
    class LlmDeprecationConfigModel < ::Elevenlabs::Internal::Types::Model
      # Number of days before the provider deprecation date when warnings start being shown.
      field :warning_start_days, -> { Integer }, optional: false, nullable: false
      # Number of days before the provider deprecation date when traffic starts being routed to the replacement model.
      field :fallback_start_days, -> { Integer }, optional: false, nullable: false
      # Number of days before the provider deprecation date when all traffic is routed to the replacement model.
      field :fallback_complete_days, -> { Integer }, optional: false, nullable: false
      # Percentage of traffic routed to the replacement model when fallback begins.
      field :fallback_start_percentage, -> { Integer }, optional: false, nullable: false
      # Percentage of traffic routed to the replacement model when fallback is complete.
      field :fallback_complete_percentage, -> { Integer }, optional: false, nullable: false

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

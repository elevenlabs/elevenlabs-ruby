# frozen_string_literal: true

module Elevenlabs
  module Types
    class BehaviorOverride < ::Elevenlabs::Internal::Types::Model
      # Verbosity override. Underlying default applies when unset.
      field :verbosity, -> { ::Elevenlabs::Types::Verbosity }, optional: true, nullable: true
      # Output format override. Underlying default applies when unset.
      field :output_format, -> { ::Elevenlabs::Types::OutputFormat }, optional: true, nullable: true
      # Interaction budget override. Underlying default applies when unset.
      field :interaction_budget, -> { ::Elevenlabs::Types::InteractionBudget }, optional: true, nullable: true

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

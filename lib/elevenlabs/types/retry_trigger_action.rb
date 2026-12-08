# frozen_string_literal: true

module Elevenlabs
  module Types
    class RetryTriggerAction < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::RetryTriggerActionType }, optional: true, nullable: false
      # Custom feedback to inject into the agent when retrying after guardrail trigger.
      field :feedback, -> { String }, optional: true, nullable: false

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

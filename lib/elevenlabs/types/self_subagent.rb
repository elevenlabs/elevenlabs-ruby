# frozen_string_literal: true

module Elevenlabs
  module Types
    # The agent itself, run on the same branch with none of the conversation.
    class SelfSubagent < ::Elevenlabs::Internal::Types::Model
      # Whether to wait for the reply, or keep going and get it later in the conversation.
      field :execution_mode, -> { ::Elevenlabs::Types::SelfSubagentExecutionMode }, optional: true, nullable: false
      # How long the agent may run before it's stopped.
      field :timeout_secs, -> { Integer }, optional: true, nullable: false
      # When the agent should hand work to itself. Defaults to a built-in description.
      field :description, -> { String }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_integer!(timeout_secs, 'timeout_secs', min: 10, max: 3600)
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

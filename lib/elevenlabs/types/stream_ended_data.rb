# frozen_string_literal: true

module Elevenlabs
  module Types
    class StreamEndedData < ::Elevenlabs::Internal::Types::Model
      field :status, -> { ::Elevenlabs::Types::AgentOutputStatus }, optional: false, nullable: false
      field :error, -> { ::Elevenlabs::Types::AgentOutputError }, optional: true, nullable: false
      # The actions the agent waits on. Answer each `client_tool_call` with a `client_tool_result` item in `input` to continue.
      field :required_actions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ClientToolCallRequiredAction] }, optional: true, nullable: false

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

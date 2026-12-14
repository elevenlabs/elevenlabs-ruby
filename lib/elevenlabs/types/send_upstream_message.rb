# frozen_string_literal: true

module Elevenlabs
  module Types
    module SendUpstreamMessage
      extend ::Elevenlabs::Internal::Types::Union

      discriminant :type
      member -> { ::Elevenlabs::Types::InitAck }, key: 'init_ack'
      member -> { ::Elevenlabs::Types::AgentResponse }, key: 'agent_response'
      member -> { ::Elevenlabs::Types::Pong }, key: 'pong'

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # MCP connection status with array of integration statuses.
    class McpConnectionStatusMcpConnectionStatus < ::Elevenlabs::Internal::Types::Model
      field :integrations, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::McpConnectionStatusMcpConnectionStatusIntegrationsItem] }, optional: true, nullable: false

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

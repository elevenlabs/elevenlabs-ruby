# frozen_string_literal: true

module Elevenlabs
  module Types
    module McpToolCallClientEventMcpToolCall
      extend ::Elevenlabs::Internal::Types::Union

      discriminant :state
      member -> { ::Elevenlabs::Types::McpToolCallClientEventLoadingData }, key: 'loading'
      member -> { ::Elevenlabs::Types::McpToolCallClientEventAwaitingApprovalData }, key: 'awaiting_approval'
      member -> { ::Elevenlabs::Types::McpToolCallClientEventSuccessData }, key: 'success'
      member -> { ::Elevenlabs::Types::McpToolCallClientEventFailureData }, key: 'failure'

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class McpToolApprovalResult < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::McpToolApprovalResultType }, optional: true, nullable: false
      # The ID of the tool call this approval responds to.
      field :tool_call_id, -> { String }, optional: false, nullable: false
      # Whether the user approved the tool call.
      field :is_approved, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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

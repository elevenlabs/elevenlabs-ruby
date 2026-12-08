# frozen_string_literal: true

module Elevenlabs
  module Types
    # Model for storing tool approval hashes for per-tool approval.
    class McpToolApprovalHash < ::Elevenlabs::Internal::Types::Model
      # The name of the MCP tool
      field :tool_name, -> { String }, optional: false, nullable: false
      # SHA256 hash of the tool's parameters and description
      field :tool_hash, -> { String }, optional: false, nullable: false
      # Defines the tool-level approval policy.
      field :approval_policy, -> { ::Elevenlabs::Types::McpToolApprovalPolicy }, optional: true, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    class McpServerConfigOutput < ::Elevenlabs::Internal::Types::Model
      # Defines the MCP server-level approval policy for tool execution.
      field :approval_policy, -> { ::Elevenlabs::Types::McpApprovalPolicy }, optional: true, nullable: false
      # List of tool approval hashes for per-tool approval when approval_policy is REQUIRE_APPROVAL_PER_TOOL
      field :tool_approval_hashes, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::McpToolApprovalHash] }, optional: true, nullable: false
      # Supported MCP server transport types.
      field :transport, -> { ::Elevenlabs::Types::McpServerTransport }, optional: true, nullable: false
      # The URL of the MCP server, if this contains a secret please store as a workspace secret, otherwise store as a plain string. Must use https
      field :url, -> { ::Elevenlabs::Types::McpServerConfigOutputUrl }, optional: false, nullable: false
      # The secret token (Authorization header) stored as a workspace secret or in-place secret
      field :secret_token, -> { ::Elevenlabs::Types::McpServerConfigOutputSecretToken }, optional: true, nullable: true
      # The headers included in the request
      field :request_headers, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::McpServerConfigOutputRequestHeadersValue] }, optional: true, nullable: false
      # Entries sent in the MCP `_meta` field of tools/call requests. Values may be JSON scalars, or references to a workspace secret, dynamic variable, or environment variable resolved per call.
      field :request_meta, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::McpServerConfigOutputRequestMetaValue] }, optional: true, nullable: false
      # Optional auth connection to use for authentication with this MCP server
      field :auth_connection, -> { ::Elevenlabs::Types::McpServerConfigOutputAuthConnection }, optional: true, nullable: true
      field :name, -> { String }, optional: false, nullable: false
      field :description, -> { String }, optional: true, nullable: false
      # DEPRECATED: use `pre_tool_speech` instead. If true, all tools from this MCP server will require pre-tool execution speech.
      field :force_pre_tool_speech, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :pre_tool_speech, -> { ::Elevenlabs::Types::PreToolSpeechMode }, optional: true, nullable: false
      # DEPRECATED: use `interruption_mode` instead. If true, the user will not be able to interrupt the agent while any tool from this MCP server is running.
      field :disable_interruptions, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :interruption_mode, -> { ::Elevenlabs::Types::ToolInterruptionMode }, optional: true, nullable: false
      # Predefined tool call sound type to play during tool execution for all tools from this MCP server
      field :tool_call_sound, -> { ::Elevenlabs::Types::ToolCallSoundType }, optional: true, nullable: false
      # Determines how the tool call sound should be played.
      field :tool_call_sound_behavior, -> { ::Elevenlabs::Types::ToolCallSoundBehavior }, optional: true, nullable: false
      field :execution_mode, -> { ::Elevenlabs::Types::ToolExecutionMode }, optional: true, nullable: false
      # How the agent receives a result too large to keep in the conversation. With enabled true, the agent sees a preview and reads the parts it needs; with enabled false, it always gets the whole result. A new server that leaves this out gets enabled true. Applies to every tool from this MCP server unless overridden per tool.
      field :large_result_handling, -> { ::Elevenlabs::Types::LargeResultHandling }, optional: true, nullable: false
      # The maximum time in seconds to wait for each MCP tool call to complete. Must be between 5 and 300 seconds (inclusive).
      field :response_timeout_secs, -> { Integer }, optional: true, nullable: false
      # List of per-tool configuration overrides that override the server-level defaults for specific tools
      field :tool_config_overrides, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::McpToolConfigOverrideOutput] }, optional: true, nullable: false
      # Whether to disable HTTP compression for this MCP server. Enable this if the server does not support compressed responses.
      field :disable_compression, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(response_timeout_secs, 'response_timeout_secs', min: 5, max: 300)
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

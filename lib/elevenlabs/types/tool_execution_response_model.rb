# frozen_string_literal: true

module Elevenlabs
  module Types
    class ToolExecutionResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the tool that was executed
      field :tool_id, -> { String }, optional: false, nullable: false
      # The request/call ID associated with this tool execution
      field :tool_request_id, -> { String }, optional: false, nullable: false
      # The ID of the conversation where the tool was executed
      field :conversation_id, -> { String }, optional: false, nullable: false
      # The ID of the agent that ran the tool
      field :agent_id, -> { String }, optional: false, nullable: false
      # The branch ID if the agent has branches
      field :branch_id, -> { String }, optional: true, nullable: true
      # Unix timestamp when the tool was executed
      field :timestamp, -> { Float }, optional: false, nullable: false
      # How long the tool execution took
      field :latency_secs, -> { Float }, optional: false, nullable: false
      # Whether the tool execution failed
      field :is_error, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # LLM-extracted parameters sent to the tool (JSON string)
      field :request_payload, -> { String }, optional: true, nullable: true
      # Response returned by the tool
      field :response_payload, -> { String }, optional: true, nullable: true
      # Error message if the tool execution failed
      field :error_message, -> { String }, optional: true, nullable: true
      # Error category (internal, customer_config, customer_auth, external_server, external_client, client_timeout, unknown)
      field :error_type, -> { String }, optional: true, nullable: true
      field :id, -> { String }, optional: false, nullable: false
      field :tool_call_details, -> { ::Elevenlabs::Types::ToolExecutionResponseModelToolCallDetails }, optional: true, nullable: true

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

# frozen_string_literal: true

module Elevenlabs
  module Types
    # A webhook tool is a tool that calls an external webhook from our server
    class WebhookToolConfigOutput < ::Elevenlabs::Internal::Types::Model
      # The type of tool
      field :type, -> { ::Elevenlabs::Types::WebhookToolConfigOutputType }, optional: true, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      # Description of when the tool should be used and what it does.
      field :description, -> { String }, optional: false, nullable: false
      # The maximum time in seconds to wait for the tool call to complete. Must be between 5 and 300 seconds (inclusive).
      field :response_timeout_secs, -> { Integer }, optional: true, nullable: false
      # DEPRECATED: use `interruption_mode` instead. If true, the user will not be able to interrupt the agent while this tool is running.
      field :disable_interruptions, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :interruption_mode, -> { ::Elevenlabs::Types::ToolInterruptionMode }, optional: true, nullable: false
      # DEPRECATED: use `pre_tool_speech` instead. If true, the agent will speak before the tool call.
      field :force_pre_tool_speech, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :pre_tool_speech, -> { ::Elevenlabs::Types::PreToolSpeechMode }, optional: true, nullable: false
      # Configuration for extracting values from tool responses and assigning them to dynamic variables
      field :assignments, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DynamicVariableAssignment] }, optional: true, nullable: false
      # Predefined tool call sound type to play during tool execution. If not specified, no tool call sound will be played.
      field :tool_call_sound, -> { ::Elevenlabs::Types::ToolCallSoundType }, optional: true, nullable: false
      # Determines how the tool call sound should be played.
      field :tool_call_sound_behavior, -> { ::Elevenlabs::Types::ToolCallSoundBehavior }, optional: true, nullable: false
      # Controls how tool errors are processed before being shared with the agent.
      field :tool_error_handling_mode, -> { ::Elevenlabs::Types::ToolErrorHandlingMode }, optional: true, nullable: false
      # How the agent receives a result too large to keep in the conversation. With enabled true, the agent sees a preview of a large result and reads the parts it needs; webhook and API integration tools then accept responses up to 2 MiB when the conversation has read_tool_result. With enabled false, the agent always gets the whole result, and webhook and API integration responses over 256 KiB fail. When omitted or null, a new tool gets enabled true and an update keeps the stored value. A tool returned with null behaves as enabled false.
      field :large_result_handling, -> { ::Elevenlabs::Types::LargeResultHandling }, optional: true, nullable: false
      field :dynamic_variables, -> { ::Elevenlabs::Types::DynamicVariablesConfig }, optional: true, nullable: false
      field :execution_mode, -> { ::Elevenlabs::Types::ToolExecutionMode }, optional: true, nullable: false
      field :api_schema, -> { ::Elevenlabs::Types::WebhookToolApiSchemaConfigOutput }, optional: false, nullable: false
      # Whether to resolve a redirect from the endpoint and return the final response. One redirect is followed, as a GET without the request body; nothing configured on this tool (headers, authentication, client certificate) is sent to the redirect target. Both the endpoint and the redirect target must use HTTPS. Not supported for API integration tools.
      field :follow_redirects, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Domains a redirect may point at, e.g. 'test.example.com'. Required when following redirects, and a target outside the list is refused.
      field :follow_redirects_allowed_domains, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(name, 'name', pattern: /^[a-zA-Z0-9_-]{1,64}$/)
        ::Elevenlabs::Validator.validate_integer!(response_timeout_secs, 'response_timeout_secs', min: 5, max: 300)
        ::Elevenlabs::Validator.validate_array!(follow_redirects_allowed_domains, 'follow_redirects_allowed_domains', max_items: 20)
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

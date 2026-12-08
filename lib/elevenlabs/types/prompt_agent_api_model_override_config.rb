# frozen_string_literal: true

module Elevenlabs
  module Types
    class PromptAgentAPIModelOverrideConfig < ::Elevenlabs::Internal::Types::Model
      # Whether to allow overriding the prompt field.
      field :prompt, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the llm field.
      field :llm, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the reasoning_effort field.
      field :reasoning_effort, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the tool_ids field.
      field :tool_ids, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the tool_ids_strict field.
      field :tool_ids_strict, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the native_mcp_server_ids field.
      field :native_mcp_server_ids, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the knowledge_base field.
      field :knowledge_base, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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

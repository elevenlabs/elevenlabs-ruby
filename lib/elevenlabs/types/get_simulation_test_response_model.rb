# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetSimulationTestResponseModel < ::Elevenlabs::Internal::Types::Model
      # The access information for the requesting user on this test.
      field :access_info, -> { ::Elevenlabs::Types::ResourceAccessInfo }, optional: true, nullable: false
      # Metadata of a conversation this test was created from (if applicable).
      field :from_conversation_metadata, -> { ::Elevenlabs::Types::TestFromConversationMetadataOutput }, optional: true, nullable: false
      # Dynamic variables to replace in the agent config during testing
      field :dynamic_variables, -> { Object }, optional: true, nullable: false
      field :chat_history, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ConversationHistoryTranscriptCommonModelOutput] }, optional: true, nullable: false
      # Simulate the test as if the conversation originated from this channel.
      field :conversation_initiation_source, -> { ::Elevenlabs::Types::ConversationInitiationSource }, optional: true, nullable: false
      # The environment to resolve environment-specific variable values against when running this test (URL, headers, auth connections). If not provided, defaults to 'production'. For simulation tests, simulation_environment takes precedence when set.
      field :environment, -> { String }, optional: true, nullable: true
      field :type, -> { ::Elevenlabs::Types::GetSimulationTestResponseModelType }, optional: true, nullable: false
      # Deprecated legacy single success criterion. Use success_conditions instead. At least one of success_condition or success_conditions is required.
      field :success_condition, -> { String }, optional: true, nullable: true
      # List of prompts that evaluate whether the simulation was successful. If provided, all criteria are evaluated and merged into a final result. Capped at the maximum number of evaluation criteria.
      field :success_conditions, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Description of the simulation scenario and user persona for simulation tests.
      field :simulation_scenario, -> { String }, optional: true, nullable: false
      # Maximum number of conversation turns for simulation tests.
      field :simulation_max_turns, -> { Integer }, optional: true, nullable: false
      # The environment to use when running this simulation test. If not provided, defaults to 'production'.
      field :simulation_environment, -> { String }, optional: true, nullable: true
      # Simulation/preview-side config: tools are identified by IDs, resolved to names at runtime.
      field :tool_mock_config, -> { ::Elevenlabs::Types::SimulationToolMockBehaviorConfig }, optional: true, nullable: false
      # Test-specific response mocks, keyed by tool ID. Applied ahead of the tool's shared mocks and only within this test. Only take effect for tools that are mocked (see tool_mock_config). For the escalate tool ('__system_escalate'), a mock's is_error picks the outcome (false: the conversation is handed over and ends, true: the escalation fails and the rule's on_failure applies), its mock_result is ignored, and an escalation no mock matches fails. Mocking escalate requires conversation_initiation_source.
      field :tool_mock_overrides, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ToolResponseMockConfigOutput]] }, optional: true, nullable: false
      # LLM model to use for evaluating simulation results.
      field :evaluation_model, -> { ::Elevenlabs::Types::Llm }, optional: true, nullable: false
      # LLM model for the simulated user.
      field :simulated_user_model, -> { ::Elevenlabs::Types::Llm }, optional: true, nullable: false
      field :id, -> { String }, optional: false, nullable: false
      field :name, -> { String }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(chat_history, 'chat_history', max_items: 200)
        ::Elevenlabs::Validator.validate_array!(success_conditions, 'success_conditions', max_items: 30)
        ::Elevenlabs::Validator.validate_integer!(simulation_max_turns, 'simulation_max_turns', min: 1, max: 50)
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

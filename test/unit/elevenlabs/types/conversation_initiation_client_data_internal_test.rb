# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ConversationInitiationClientDataInternalTest < Minitest::Test
  def test_round_trip
    wire = { 'conversation_config_override' => { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'stability' => 1, 'speed' => 1, 'similarity_boost' => 1, 'clone_strength' => 1, 'gain_db' => 1 }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1 }, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'max_conversation_duration_message' => 'test-value' } }, 'custom_llm_extra_body' => {}, 'user_id' => 'test-value', 'source_info' => { 'source' => 'unknown', 'version' => 'test-value' }, 'branch_id' => 'test-value', 'environment' => 'test-value', 'starting_workflow_node_id' => 'test-value', 'procedure_ids' => ['test-value'], 'start_procedure_ids' => ['test-value'], 'dynamic_variables' => {}, 'tool_mock_config' => { 'mocking_strategy' => 'all', 'fallback_strategy' => 'call_real_tool', 'mocked_tool_names' => ['test-value'] }, 'tool_mock_overrides' => { 'key' => [{ 'parameter_conditions' => [{ 'eval' => { 'type' => 'llm', 'description' => 'test-value' }, 'path' => 'test-value' }], 'mock_result' => 'test-value', 'is_error' => true }] } }

    instance = ::Elevenlabs::Types::ConversationInitiationClientDataInternal.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

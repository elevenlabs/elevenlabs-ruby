# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ConversationSimulationSpecificationTest < Minitest::Test
  def test_round_trip
    wire = { 'simulated_user_config' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value', 'text_behavior_overrides' => { 'key' => {} }, 'subagent_config' => {}, 'prompt' => { 'prompt' => 'test-value', 'thinking_budget' => 1, 'enable_reasoning_summary' => true, 'temperature' => 1, 'max_tokens' => 1, 'tool_ids' => ['test-value'], 'tool_ids_strict' => true, 'enable_parallel_tool_calls' => true, 'mcp_server_ids' => ['test-value'], 'native_mcp_server_ids' => ['test-value'], 'ignore_default_personality' => true, 'timezone' => 'test-value', 'cascade_timeout_seconds' => 2 } }, 'tool_mock_config' => { 'key' => { 'default_return_value' => 'test-value', 'default_is_error' => true } }, 'partial_conversation_history' => [{ 'role' => 'user', 'agent_metadata' => { 'agent_id' => 'test-value', 'branch_id' => 'test-value', 'workflow_node_id' => 'test-value', 'version_id' => 'test-value' }, 'message' => 'test-value', 'multivoice_message' => { 'parts' => [{ 'text' => 'test-value', 'voice_label' => 'test-value', 'time_in_call_secs' => 1 }] }, 'tool_calls' => [{ 'request_id' => 'test-value', 'tool_name' => 'test-value', 'tool_id' => 'test-value', 'params_as_json' => 'test-value', 'tool_has_been_called' => true }], 'tool_results' => [{ 'request_id' => 'test-value', 'tool_name' => 'test-value', 'tool_id' => 'test-value', 'result_value' => 'test-value', 'is_error' => true, 'is_blocked' => true, 'tool_has_been_called' => true, 'tool_latency_secs' => 1, 'error_type' => 'test-value', 'raw_error_message' => 'test-value' }], 'feedback' => { 'score' => 'like', 'time_in_call_secs' => 1 }, 'llm_override' => 'test-value', 'producing_llm' => 'test-value', 'time_in_call_secs' => 1, 'conversation_turn_metrics' => { 'convai_asr_provider' => 'test-value', 'convai_tts_model' => 'test-value', 'convai_tts_cascade' => 'test-value', 'voice_id' => 'test-value', 'language' => 'test-value' }, 'rag_retrieval_info' => { 'chunks' => [{ 'document_id' => 'test-value', 'chunk_id' => 'test-value', 'vector_distance' => 1 }], 'embedding_model' => 'e5_mistral_7b_instruct', 'retrieval_query' => 'test-value', 'rag_latency_secs' => 1, 'used_chunk_ids' => ['test-value'] }, 'llm_usage' => {}, 'interrupted' => true, 'ignored_as_backchannel' => true, 'platform_event' => 'user_turn_timeout', 'original_message' => 'test-value', 'reasoning' => [{ 'summary' => 'test-value', 'provider_redact' => true }], 'source_medium' => 'audio', 'source_event_id' => 1, 'used_static_kb_document_ids' => ['test-value'], 'user_identifier' => 'test-value', 'id' => 'test-value', 'created_at_unix_ms' => 1, 'triggered_guardrails' => [{ 'guardrail_type' => 'custom', 'guardrail_name' => 'test-value' }] }], 'dynamic_variables' => {} }

    instance = ::Elevenlabs::Types::ConversationSimulationSpecification.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

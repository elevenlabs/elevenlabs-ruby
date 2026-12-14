# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class BodySimulatesAConversationStreamV1ConvaiAgentsAgentIdSimulateConversationStreamPostTest < Minitest::Test
  def test_round_trip
    wire = { 'simulation_specification' => { 'simulated_user_config' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'dynamic_variables' => {}, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' }, 'tool_mock_config' => { 'key' => { 'default_return_value' => 'test-value', 'default_is_error' => true } }, 'partial_conversation_history' => [{ 'role' => 'user', 'message' => 'test-value', 'llm_override' => 'test-value', 'producing_llm' => 'test-value', 'time_in_call_secs' => 1, 'interrupted' => true, 'ignored_as_backchannel' => true, 'original_message' => 'test-value', 'source_event_id' => 1, 'used_static_kb_document_ids' => ['test-value'], 'user_identifier' => 'test-value', 'id' => 'test-value', 'created_at_unix_ms' => 1 }], 'dynamic_variables' => {} }, 'extra_evaluation_criteria' => [{ 'id' => 'test-value', 'name' => 'test-value', 'type' => 'prompt', 'conversation_goal_prompt' => 'test-value', 'use_knowledge_base' => true, 'scope' => 'conversation', 'llm' => 'gpt-4o-mini', 'scoring_mode' => 'binary', 'max_score' => 1, 'score_instructions' => 'test-value' }], 'new_turns_limit' => 100 }

    instance = ::Elevenlabs::Types::BodySimulatesAConversationStreamV1ConvaiAgentsAgentIdSimulateConversationStreamPost.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

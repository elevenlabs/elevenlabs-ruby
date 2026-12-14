# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class GetTestSuiteInvocationResponseModelTest < Minitest::Test
  def test_round_trip
    wire = { 'id' => 'test-value', 'name' => 'test-value', 'agent_id' => 'test-value', 'branch_id' => 'test-value', 'version_id' => 'test-value', 'ran_against_draft' => true, 'created_at' => 1, 'folder_id' => 'test-value', 'repeat_count' => 1, 'cancelled' => true, 'bucketing_status' => 'pending', 'result_groups' => [{ 'test_id' => 'test-value', 'test_name' => 'test-value', 'workflow_node_id' => 'test-value', 'buckets' => [{ 'test_run_ids' => ['test-value'], 'title' => 'test-value', 'reason' => 'test-value', 'status' => 'pending' }] }], 'test_runs' => [{ 'test_run_id' => 'test-value', 'test_info' => { 'dynamic_variables' => {}, 'environment' => 'test-value', 'success_condition' => 'test-value' }, 'test_invocation_id' => 'test-value', 'agent_id' => 'test-value', 'branch_id' => 'test-value', 'version_id' => 'test-value', 'ran_against_draft' => true, 'workflow_node_id' => 'test-value', 'status' => 'pending', 'agent_responses' => [{ 'role' => 'user', 'message' => 'test-value', 'llm_override' => 'test-value', 'producing_llm' => 'test-value', 'time_in_call_secs' => 1, 'interrupted' => true, 'ignored_as_backchannel' => true, 'original_message' => 'test-value', 'source_event_id' => 1, 'used_static_kb_document_ids' => ['test-value'], 'user_identifier' => 'test-value', 'id' => 'test-value', 'created_at_unix_ms' => 1 }], 'triggered_guardrails' => [{ 'guardrail_type' => 'custom', 'guardrail_name' => 'test-value' }], 'test_id' => 'test-value', 'test_name' => 'test-value', 'condition_result' => { 'result' => 'success' }, 'last_updated_at_unix' => 1, 'metadata' => { 'workspace_id' => 'test-value', 'test_name' => 'test-value', 'ran_by_user_email' => 'test-value' }, 'root_folder_id' => 'test-value', 'root_folder_name' => 'test-value', 'environment' => 'test-value', 'credits_used' => 1, 'charging' => { 'dev_discount' => true, 'is_burst' => true, 'tier' => 'test-value', 'llm_price' => 1, 'llm_charge' => 1, 'call_charge' => 1, 'platform_charge' => 1, 'platform_price' => 1, 'free_minutes_consumed' => 1, 'free_llm_dollars_consumed' => 1, 'voice_surcharge_charge' => 1 } }] }

    instance = ::Elevenlabs::Types::GetTestSuiteInvocationResponseModel.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

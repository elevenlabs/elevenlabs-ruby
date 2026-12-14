# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class OutboundCallRecipientResponseModelTest < Minitest::Test
  def test_round_trip
    wire = { 'id' => 'test-value', 'phone_number' => 'test-value', 'whatsapp_user_id' => 'test-value', 'status' => 'pending', 'created_at_unix' => 1, 'updated_at_unix' => 1, 'conversation_id' => 'test-value', 'conversation_initiation_client_data' => { 'conversation_config_override' => {}, 'custom_llm_extra_body' => {}, 'user_id' => 'test-value', 'source_info' => { 'version' => 'test-value' }, 'branch_id' => 'test-value', 'environment' => 'test-value', 'starting_workflow_node_id' => 'test-value', 'procedure_ids' => ['test-value'], 'start_procedure_ids' => ['test-value'], 'dynamic_variables' => {}, 'tool_mock_config' => { 'mocked_tool_names' => ['test-value'] }, 'tool_mock_overrides' => { 'key' => [{ 'mock_result' => 'test-value', 'is_error' => true }] } } }

    instance = ::Elevenlabs::Types::OutboundCallRecipientResponseModel.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

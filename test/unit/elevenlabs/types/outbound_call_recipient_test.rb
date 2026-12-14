# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class OutboundCallRecipientTest < Minitest::Test
  def test_round_trip
    wire = { 'id' => 'test-value', 'phone_number' => 'test-value', 'whatsapp_user_id' => 'test-value', 'conversation_initiation_client_data' => { 'conversation_config_override' => {}, 'custom_llm_extra_body' => {}, 'user_id' => 'test-value', 'source_info' => { 'version' => 'test-value' }, 'branch_id' => 'test-value', 'environment' => 'test-value', 'starting_workflow_node_id' => 'test-value', 'procedure_ids' => ['test-value'], 'start_procedure_ids' => ['test-value'], 'dynamic_variables' => {} } }

    instance = ::Elevenlabs::Types::OutboundCallRecipient.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

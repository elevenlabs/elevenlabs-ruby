# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class AddLeadsRequestTest < Minitest::Test
  def test_round_trip
    wire = { 'recipients' => [{ 'phone_number' => 'test-value', 'phone_numbers' => ['test-value'], 'whatsapp_user_id' => 'test-value', 'id' => 'test-value', 'timezone_override' => 'test-value', 'conversation_initiation_client_data' => { 'custom_llm_extra_body' => {}, 'user_id' => 'test-value', 'branch_id' => 'test-value', 'environment' => 'test-value', 'starting_workflow_node_id' => 'test-value', 'procedure_ids' => ['test-value'], 'start_procedure_ids' => ['test-value'], 'dynamic_variables' => {} } }] }

    instance = ::Elevenlabs::Agents::OutboundCampaigns::Leads::Types::AddLeadsRequest.new(wire)

    assert_equal(wire, instance.to_h.except('campaign_id'))
  end
end

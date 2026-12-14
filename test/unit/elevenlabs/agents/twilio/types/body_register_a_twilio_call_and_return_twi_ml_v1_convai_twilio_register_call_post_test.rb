# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class BodyRegisterATwilioCallAndReturnTwiMlV1ConvaiTwilioRegisterCallPostTest < Minitest::Test
  def test_round_trip
    wire = { 'agent_id' => 'test-value', 'from_number' => 'test-value', 'to_number' => 'test-value', 'direction' => 'inbound', 'conversation_initiation_client_data' => { 'conversation_config_override' => {}, 'custom_llm_extra_body' => {}, 'user_id' => 'test-value', 'source_info' => { 'version' => 'test-value' }, 'branch_id' => 'test-value', 'environment' => 'test-value', 'starting_workflow_node_id' => 'test-value', 'procedure_ids' => ['test-value'], 'start_procedure_ids' => ['test-value'], 'dynamic_variables' => {} } }

    instance = ::Elevenlabs::Agents::Twilio::Types::BodyRegisterATwilioCallAndReturnTwiMlV1ConvaiTwilioRegisterCallPost.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

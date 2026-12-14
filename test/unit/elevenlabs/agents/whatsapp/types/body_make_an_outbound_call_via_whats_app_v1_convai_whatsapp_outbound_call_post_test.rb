# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class BodyMakeAnOutboundCallViaWhatsAppV1ConvaiWhatsappOutboundCallPostTest < Minitest::Test
  def test_round_trip
    wire = { 'whatsapp_phone_number_id' => 'test-value', 'whatsapp_user_id' => 'test-value', 'whatsapp_call_permission_request_template_name' => 'test-value', 'whatsapp_call_permission_request_template_language_code' => 'test-value', 'agent_id' => 'test-value', 'conversation_initiation_client_data' => { 'conversation_config_override' => {}, 'custom_llm_extra_body' => {}, 'user_id' => 'test-value', 'source_info' => { 'version' => 'test-value' }, 'branch_id' => 'test-value', 'environment' => 'test-value', 'starting_workflow_node_id' => 'test-value', 'procedure_ids' => ['test-value'], 'start_procedure_ids' => ['test-value'], 'dynamic_variables' => {} } }

    instance = ::Elevenlabs::Agents::Whatsapp::Types::BodyMakeAnOutboundCallViaWhatsAppV1ConvaiWhatsappOutboundCallPost.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class BatchCallDetailedResponseTest < Minitest::Test
  def test_round_trip
    wire = { 'id' => 'test-value', 'phone_number_id' => 'test-value', 'phone_provider' => 'twilio', 'whatsapp_params' => { 'whatsapp_phone_number_id' => 'test-value', 'whatsapp_call_permission_request_template_name' => 'test-value', 'whatsapp_call_permission_request_template_language_code' => 'test-value' }, 'name' => 'test-value', 'agent_id' => 'test-value', 'branch_id' => 'test-value', 'environment' => 'test-value', 'created_at_unix' => 1, 'scheduled_time_unix' => 1, 'timezone' => 'test-value', 'total_calls_dispatched' => 1, 'total_calls_scheduled' => 1, 'total_calls_finished' => 1, 'last_updated_at_unix' => 1, 'status' => 'pending', 'retry_count' => 1, 'telephony_call_config' => { 'ringing_timeout_secs' => 1, 'twilio_call_recording_enabled' => true, 'twilio_machine_detection' => {} }, 'target_concurrency_limit' => 1, 'agent_name' => 'test-value', 'branch_name' => 'test-value', 'recipients' => [{ 'id' => 'test-value', 'phone_number' => 'test-value', 'whatsapp_user_id' => 'test-value', 'status' => 'pending', 'created_at_unix' => 1, 'updated_at_unix' => 1, 'conversation_id' => 'test-value', 'conversation_initiation_client_data' => { 'custom_llm_extra_body' => {}, 'user_id' => 'test-value', 'branch_id' => 'test-value', 'environment' => 'test-value', 'starting_workflow_node_id' => 'test-value', 'procedure_ids' => ['test-value'], 'start_procedure_ids' => ['test-value'], 'dynamic_variables' => {} } }] }

    instance = ::Elevenlabs::Types::BatchCallDetailedResponse.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

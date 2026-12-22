# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ReceptionConversationDetailTest < Minitest::Test
  def test_round_trip
    wire = { 'conversation_id' => 'test-value', 'workspace_id' => 'test-value', 'agent_id' => 'test-value', 'channel' => 'phone', 'direction' => 'inbound', 'call_sid' => 'test-value', 'status' => 'initiated', 'start_time_unix_secs' => 1, 'call_duration_secs' => 1, 'usage' => { 'channels' => [{ 'channel' => 'phone', 'quantity' => 1 }], 'llm_tokens' => [{ 'charge_type' => 'llm_input_tokens', 'model' => 'gpt-4o-mini', 'quantity' => 1 }], 'state' => 'within_allowance' }, 'analysis' => { 'title' => 'test-value', 'summary' => 'test-value', 'intent' => 'test-value', 'priority' => 'emergency', 'is_spam' => true }, 'recording_available' => true, 'transcript' => [{ 'role' => 'receptionist', 'message' => 'test-value', 'time_in_call_secs' => 1 }], 'messages' => [{ 'message_id' => 'test-value', 'body' => 'test-value', 'from_name' => 'test-value', 'from_phone' => 'test-value', 'phone_verified' => true, 'label' => 'test-value', 'priority' => 'emergency', 'created_at_unix' => 1 }], 'knowledge_gaps' => [{ 'knowledge_gap_id' => 'test-value', 'question' => 'test-value', 'answer' => 'test-value', 'status' => 'open', 'created_at_unix' => 1 }] }

    instance = ::Elevenlabs::Types::ReceptionConversationDetail.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

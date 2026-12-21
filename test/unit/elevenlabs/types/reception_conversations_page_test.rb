# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ReceptionConversationsPageTest < Minitest::Test
  def test_round_trip
    wire = { 'conversations' => [{ 'conversation_id' => 'test-value', 'workspace_id' => 'test-value', 'agent_id' => 'test-value', 'channel' => 'phone', 'direction' => 'inbound', 'call_sid' => 'test-value', 'status' => 'initiated', 'start_time_unix_secs' => 1, 'call_duration_secs' => 1, 'usage' => { 'channels' => [{ 'channel' => 'phone', 'quantity' => 1 }], 'llm_tokens' => [{ 'charge_type' => 'llm_input_tokens', 'model' => 'gpt-4o-mini', 'quantity' => 1 }], 'state' => 'within_allowance' }, 'analysis' => { 'title' => 'test-value', 'summary' => 'test-value', 'intent' => 'test-value', 'priority' => 'emergency', 'is_spam' => true } }], 'next_cursor' => 'test-value', 'has_more' => true }

    instance = ::Elevenlabs::Types::ReceptionConversationsPage.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

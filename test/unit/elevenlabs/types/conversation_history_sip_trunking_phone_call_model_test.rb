# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ConversationHistorySipTrunkingPhoneCallModelTest < Minitest::Test
  def test_round_trip
    wire = { 'direction' => 'inbound', 'phone_number_id' => 'test-value', 'agent_number' => 'test-value', 'external_number' => 'test-value', 'call_result' => 'answered', 'type' => 'sip_trunking', 'call_id' => 'test-value', 'call_sid' => 'test-value', 'conference_transfer_sip_call_id' => 'test-value', 'sip_header_dynamic_variables' => { 'key' => 'test-value' } }

    instance = ::Elevenlabs::Types::ConversationHistorySipTrunkingPhoneCallModel.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

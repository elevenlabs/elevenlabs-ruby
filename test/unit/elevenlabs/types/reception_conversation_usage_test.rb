# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ReceptionConversationUsageTest < Minitest::Test
  def test_round_trip
    wire = { 'channels' => [{ 'channel' => 'phone', 'quantity' => 1 }], 'llm_tokens' => [{ 'charge_type' => 'llm_input_tokens', 'model' => 'gpt-4o-mini', 'quantity' => 1 }], 'state' => 'within_allowance' }

    instance = ::Elevenlabs::Types::ReceptionConversationUsage.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

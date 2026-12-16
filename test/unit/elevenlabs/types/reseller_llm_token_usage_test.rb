# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ResellerLlmTokenUsageTest < Minitest::Test
  def test_round_trip
    wire = { 'charge_type' => 'llm_input_tokens', 'model' => 'gpt-4o-mini', 'quantity' => 1 }

    instance = ::Elevenlabs::Types::ResellerLlmTokenUsage.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

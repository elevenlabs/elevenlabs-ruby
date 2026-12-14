# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class InitAckTest < Minitest::Test
  def test_round_trip
    wire = { 'type' => 'init_ack', 'auth_scheme' => 'ml-dsa-44', 'sdk_name' => 'test-value', 'sdk_version' => 'test-value' }

    instance = ::Elevenlabs::Types::InitAck.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ChannelPoolTest < Minitest::Test
  def test_round_trip
    wire = { 'channels' => ['phone'], 'included_units' => 0, 'overage_price_per_unit_usd' => 0 }

    instance = ::Elevenlabs::Types::ChannelPool.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

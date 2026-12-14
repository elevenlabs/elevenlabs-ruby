# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ResellerPeriodCountersTest < Minitest::Test
  def test_round_trip
    wire = { 'credits_used' => 1, 'overage_credits' => 1, 'channel_pools' => [{ 'channels' => ['phone'], 'units_used' => 1 }] }

    instance = ::Elevenlabs::Types::ResellerPeriodCounters.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

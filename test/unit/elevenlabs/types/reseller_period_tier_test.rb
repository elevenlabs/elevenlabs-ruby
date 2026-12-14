# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ResellerPeriodTierTest < Minitest::Test
  def test_round_trip
    wire = { 'tier_id' => 'test-value', 'tier_name' => 'test-value', 'credits' => 1, 'channel_pools' => [{ 'channels' => ['phone'], 'included_units' => 1 }] }

    instance = ::Elevenlabs::Types::ResellerPeriodTier.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

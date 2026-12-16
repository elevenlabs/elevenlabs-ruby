# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ReceptionResellerWorkspacesBillingPeriodsResponseTest < Minitest::Test
  def test_round_trip
    wire = { 'workspaces' => [{ 'workspace_id' => 'test-value', 'business_name' => 'test-value', 'metadata' => { 'key' => 'test-value' }, 'periods' => [{ 'billing_cycle_id' => 'test-value', 'billing_period' => 'monthly_period', 'start_unix' => 1, 'end_unix' => 1, 'closed_by' => 'new_subscription', 'tier' => { 'tier_id' => 'test-value', 'tier_name' => 'test-value', 'credits' => 1, 'channel_pools' => [{ 'channels' => ['phone'], 'included_units' => 1 }] }, 'counters' => { 'credits_used' => 1, 'overage_credits' => 1, 'channel_pools' => [{ 'channels' => ['phone'], 'units_used' => 1 }] } }] }], 'next_cursor' => 'test-value', 'has_more' => true }

    instance = ::Elevenlabs::Types::ReceptionResellerWorkspacesBillingPeriodsResponse.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

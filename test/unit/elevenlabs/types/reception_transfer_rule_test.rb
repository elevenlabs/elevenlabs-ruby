# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ReceptionTransferRuleTest < Minitest::Test
  def test_round_trip
    wire = { 'label' => 'test-value', 'phone_number' => 'test-value', 'condition' => 'test-value', 'post_dial_digits' => 'test-value', 'id' => 'test-value', 'created_at_unix' => 1, 'updated_at_unix' => 1 }

    instance = ::Elevenlabs::Types::ReceptionTransferRule.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

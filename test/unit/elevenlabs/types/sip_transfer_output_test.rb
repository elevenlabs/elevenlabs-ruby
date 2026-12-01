# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class SipTransferOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'type' => 'sip_trunk', 'config' => { 'custom_sip_headers' => [{ 'type' => 'static', 'key' => 'test-value', 'value' => 'test-value' }], 'transfer_destination' => { 'destination' => 'test-value', 'type' => 'phone' }, 'type' => 'sip_cold_conference_transfer' } }

    instance = ::Elevenlabs::Types::SipTransferOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

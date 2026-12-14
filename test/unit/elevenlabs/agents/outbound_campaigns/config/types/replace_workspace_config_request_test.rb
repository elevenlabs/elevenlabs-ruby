# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ReplaceWorkspaceConfigRequestTest < Minitest::Test
  def test_round_trip
    wire = { 'expected_version' => 1, 'config' => { 'policy' => { 'timezone' => 'test-value' }, 'agent_policies' => { 'key' => { 'timezone' => 'test-value' } }, 'whatsapp_voice_policy' => { 'timezone' => 'test-value' } } }

    instance = ::Elevenlabs::Agents::OutboundCampaigns::Config::Types::ReplaceWorkspaceConfigRequest.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

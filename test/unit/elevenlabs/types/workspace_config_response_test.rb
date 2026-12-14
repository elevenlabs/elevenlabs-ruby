# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class WorkspaceConfigResponseTest < Minitest::Test
  def test_round_trip
    wire = { 'version' => 1, 'config' => { 'policy' => { 'timezone' => 'test-value' }, 'agent_policies' => { 'key' => { 'timezone' => 'test-value' } }, 'whatsapp_voice_policy' => { 'timezone' => 'test-value' } } }

    instance = ::Elevenlabs::Types::WorkspaceConfigResponse.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

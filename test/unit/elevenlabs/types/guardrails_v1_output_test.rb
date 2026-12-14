# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class GuardrailsV1OutputTest < Minitest::Test
  def test_round_trip
    wire = { 'version' => '1', 'focus' => { 'is_enabled' => true }, 'prompt_injection' => { 'is_enabled' => true }, 'synthetic_voice' => { 'is_enabled' => true }, 'human_voice' => { 'is_enabled' => true }, 'content' => { 'execution_mode' => 'streaming', 'config' => {}, 'trigger_action' => {} }, 'custom' => { 'config' => {} } }

    instance = ::Elevenlabs::Types::GuardrailsV1Output.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

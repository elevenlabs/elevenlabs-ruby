# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class UpdateStateToolConfigOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'system_tool_type' => 'update_state', 'updates' => [{ 'type' => 'dynamic_variable', 'variable_name' => 'test-value', 'expression' => { 'type' => 'string_literal', 'value' => 'test-value' }, 'required' => true }] }

    instance = ::Elevenlabs::Types::UpdateStateToolConfigOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

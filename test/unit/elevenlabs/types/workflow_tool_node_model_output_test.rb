# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class WorkflowToolNodeModelOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'type' => 'tool', 'label' => 'test-value', 'position' => { 'x' => 1, 'y' => 1 }, 'edge_order' => ['test-value'], 'tools' => [{ 'tool_id' => 'test-value', 'schema_overrides' => { 'key' => { 'source' => 'constant', 'constant_value' => 'test-value' } } }] }

    instance = ::Elevenlabs::Types::WorkflowToolNodeModelOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

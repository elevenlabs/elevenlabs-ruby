# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class SubagentConfigOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'agents' => [{ 'execution_mode' => 'immediate', 'timeout_secs' => 10, 'agent_id' => 'test-value', 'branch_id' => 'test-value', 'description' => 'test-value', 'parameters' => { 'description' => 'test-value', 'dynamic_variable' => 'test-value', 'constant_value' => {}, 'is_omitted' => true, 'required' => ['test-value'] } }], 'self_subagent' => { 'execution_mode' => 'immediate', 'timeout_secs' => 10, 'description' => 'test-value' }, 'pre_tool_speech' => 'force' }

    instance = ::Elevenlabs::Types::SubagentConfigOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

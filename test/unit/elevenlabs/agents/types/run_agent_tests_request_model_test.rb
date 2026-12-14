# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class RunAgentTestsRequestModelTest < Minitest::Test
  def test_round_trip
    wire = { 'name' => 'test-value', 'tests' => [{ 'test_id' => 'test-value', 'workflow_node_id' => 'test-value', 'root_folder_id' => 'test-value', 'root_folder_name' => 'test-value' }], 'agent_config_override' => { 'conversation_config' => {}, 'platform_settings' => { 'archived' => true, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'topic_discovery' => {}, 'sentiment_analysis' => {} }, 'workflow' => { 'prevent_subagent_loops' => true } }, 'branch_id' => 'test-value', 'repeat_count' => 1 }

    instance = ::Elevenlabs::Agents::Types::RunAgentTestsRequestModel.new(wire)

    assert_equal(wire, instance.to_h.except('agent_id'))
  end
end

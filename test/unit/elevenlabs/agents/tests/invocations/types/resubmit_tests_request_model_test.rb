# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ResubmitTestsRequestModelTest < Minitest::Test
  def test_round_trip
    wire = { 'test_run_ids' => ['test-value'], 'agent_config_override' => { 'conversation_config' => {}, 'platform_settings' => { 'archived' => true, 'summary_language' => 'test-value', 'auto_translate_transcript_to_app_language' => true, 'topic_discovery' => {}, 'sentiment_analysis' => {} }, 'workflow' => { 'prevent_subagent_loops' => true } }, 'agent_id' => 'test-value', 'branch_id' => 'test-value' }

    instance = ::Elevenlabs::Agents::Tests::Invocations::Types::ResubmitTestsRequestModel.new(wire)

    assert_equal(wire, instance.to_h.except('test_invocation_id'))
  end
end

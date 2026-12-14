# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class BodyCreateAgentDraftV1ConvaiAgentsAgentIdDraftsPostTest < Minitest::Test
  def test_round_trip
    wire = { 'conversation_config' => {}, 'platform_settings' => {}, 'workflow' => { 'edges' => { 'key' => { 'source' => 'test-value', 'target' => 'test-value' } }, 'nodes' => { 'key' => { 'label' => 'test-value', 'edge_order' => ['test-value'] } }, 'prevent_subagent_loops' => true }, 'name' => 'test-value', 'tags' => ['test-value'] }

    instance = ::Elevenlabs::Agents::Drafts::Types::BodyCreateAgentDraftV1ConvaiAgentsAgentIdDraftsPost.new(wire)

    assert_equal(wire, instance.to_h.except('agent_id', 'branch_id'))
  end
end

# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class AnalysisItemVersionsResponseModelTest < Minitest::Test
  def test_round_trip
    wire = { 'versions' => [{ 'id' => 'test-value', 'version_number' => 1, 'created_at_unix_secs' => 1, 'definition' => { 'name' => 'test-value', 'conversation_goal_prompt' => 'test-value', 'use_knowledge_base' => true } }], 'current_version_id' => 'test-value', 'next_cursor' => 'test-value', 'has_more' => true }

    instance = ::Elevenlabs::Types::AnalysisItemVersionsResponseModel.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ToolResponseModelTest < Minitest::Test
  def test_round_trip
    wire = { 'id' => 'test-value', 'tool_config' => { 'name' => 'test-value', 'description' => 'test-value', 'response_timeout_secs' => 5, 'disable_interruptions' => true, 'force_pre_tool_speech' => true, 'api_schema' => { 'url' => 'test-value', 'auth_resolved_params' => ['test-value'] }, 'follow_redirects' => true, 'follow_redirects_allowed_domains' => ['test-value'] }, 'access_info' => { 'is_creator' => true, 'creator_name' => 'test-value', 'creator_email' => 'test-value', 'role' => 'admin', 'anonymous_access_level_override' => 'admin', 'access_source' => 'creator' }, 'usage_stats' => { 'total_calls' => 1, 'avg_latency_secs' => 1 }, 'response_mocks' => [{ 'parameter_conditions' => [{ 'eval' => { 'type' => 'llm', 'description' => 'test-value' }, 'path' => 'test-value' }], 'mock_result' => 'test-value', 'is_error' => true }] }

    instance = ::Elevenlabs::Types::ToolResponseModel.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

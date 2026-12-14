# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ToolsResponseModelTest < Minitest::Test
  def test_round_trip
    wire = { 'tools' => [{ 'id' => 'test-value', 'tool_config' => { 'name' => 'test-value', 'description' => 'test-value', 'response_timeout_secs' => 5, 'disable_interruptions' => true, 'force_pre_tool_speech' => true, 'api_schema' => { 'url' => 'test-value', 'auth_resolved_params' => ['test-value'] }, 'follow_redirects' => true, 'follow_redirects_allowed_domains' => ['test-value'] }, 'access_info' => { 'is_creator' => true, 'creator_name' => 'test-value', 'creator_email' => 'test-value', 'role' => 'admin' }, 'usage_stats' => { 'total_calls' => 1, 'avg_latency_secs' => 1 }, 'response_mocks' => [{ 'mock_result' => 'test-value', 'is_error' => true }] }], 'next_cursor' => 'test-value', 'has_more' => true }

    instance = ::Elevenlabs::Types::ToolsResponseModel.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

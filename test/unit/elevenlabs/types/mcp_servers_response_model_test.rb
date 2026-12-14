# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class McpServersResponseModelTest < Minitest::Test
  def test_round_trip
    wire = { 'mcp_servers' => [{ 'id' => 'test-value', 'config' => { 'url' => 'test-value', 'name' => 'test-value', 'description' => 'test-value', 'force_pre_tool_speech' => true, 'disable_interruptions' => true, 'response_timeout_secs' => 5, 'disable_compression' => true }, 'access_info' => { 'is_creator' => true, 'creator_name' => 'test-value', 'creator_email' => 'test-value', 'role' => 'admin' }, 'dependent_agents' => [{ 'referenced_resource_ids' => ['test-value'], 'id' => 'test-value', 'name' => 'test-value', 'created_at_unix_secs' => 1, 'access_level' => 'admin' }], 'metadata' => { 'created_at' => 1, 'owner_user_id' => 'test-value' } }] }

    instance = ::Elevenlabs::Types::McpServersResponseModel.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

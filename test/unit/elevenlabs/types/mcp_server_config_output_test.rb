# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class McpServerConfigOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'approval_policy' => 'auto_approve_all', 'tool_approval_hashes' => [{ 'tool_name' => 'test-value', 'tool_hash' => 'test-value', 'approval_policy' => 'auto_approved' }], 'transport' => 'SSE', 'url' => 'test-value', 'secret_token' => { 'secret_id' => 'test-value' }, 'request_headers' => { 'key' => 'test-value' }, 'request_meta' => { 'key' => 'test-value' }, 'auth_connection' => { 'auth_connection_id' => 'test-value' }, 'name' => 'test-value', 'description' => 'test-value', 'force_pre_tool_speech' => true, 'pre_tool_speech' => 'auto', 'disable_interruptions' => true, 'interruption_mode' => 'allow', 'tool_call_sound' => 'typing', 'tool_call_sound_behavior' => 'auto', 'execution_mode' => 'immediate', 'large_result_handling' => { 'enabled' => true, 'max_text_result_length' => 262_144, 'max_voice_result_length' => 262_144 }, 'response_timeout_secs' => 5, 'tool_config_overrides' => [{ 'tool_name' => 'test-value', 'force_pre_tool_speech' => true, 'pre_tool_speech' => 'auto', 'disable_interruptions' => true, 'interruption_mode' => 'allow', 'tool_call_sound' => 'typing', 'tool_call_sound_behavior' => 'auto', 'execution_mode' => 'immediate', 'large_result_handling' => { 'enabled' => true, 'max_text_result_length' => 262_144, 'max_voice_result_length' => 262_144 }, 'response_timeout_secs' => 5, 'assignments' => [{ 'dynamic_variable' => 'test-value', 'value_path' => 'test-value', 'sanitize' => true, 'preserve_native_type' => true }], 'input_overrides' => { 'key' => { 'constant_value' => 'test-value' } }, 'response_mocks' => [{ 'mock_result' => 'test-value', 'is_error' => true }] }], 'disable_compression' => true }

    instance = ::Elevenlabs::Types::McpServerConfigOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

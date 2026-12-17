# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ApiIntegrationWebhookToolConfigOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'type' => 'api_integration_webhook', 'name' => 'test-value', 'description' => 'test-value', 'response_timeout_secs' => 5, 'disable_interruptions' => true, 'interruption_mode' => 'allow', 'force_pre_tool_speech' => true, 'pre_tool_speech' => 'auto', 'assignments' => [{ 'source' => 'response', 'dynamic_variable' => 'test-value', 'value_path' => 'test-value', 'sanitize' => true, 'preserve_native_type' => true }], 'tool_call_sound' => 'typing', 'tool_call_sound_behavior' => 'auto', 'tool_error_handling_mode' => 'auto', 'large_result_handling' => { 'enabled' => true, 'max_text_result_length' => 262_144, 'max_voice_result_length' => 262_144 }, 'dynamic_variables' => { 'dynamic_variable_placeholders' => {} }, 'execution_mode' => 'immediate', 'tool_version' => 'test-value', 'api_integration_id' => 'test-value', 'api_integration_connection_id' => 'test-value', 'api_schema_overrides' => { 'schema_overrides' => { 'key' => { 'constant_value' => 'test-value' } }, 'response_filter_mode' => 'all', 'response_filters' => ['test-value'], 'request_headers' => { 'key' => 'test-value' } } }

    instance = ::Elevenlabs::Types::ApiIntegrationWebhookToolConfigOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

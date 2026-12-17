# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class WebhookToolConfigOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'type' => 'webhook', 'name' => 'test-value', 'description' => 'test-value', 'response_timeout_secs' => 5, 'disable_interruptions' => true, 'interruption_mode' => 'allow', 'force_pre_tool_speech' => true, 'pre_tool_speech' => 'auto', 'assignments' => [{ 'source' => 'response', 'dynamic_variable' => 'test-value', 'value_path' => 'test-value', 'sanitize' => true, 'preserve_native_type' => true }], 'tool_call_sound' => 'typing', 'tool_call_sound_behavior' => 'auto', 'tool_error_handling_mode' => 'auto', 'large_result_handling' => { 'enabled' => true, 'max_text_result_length' => 262_144, 'max_voice_result_length' => 262_144 }, 'dynamic_variables' => { 'dynamic_variable_placeholders' => {} }, 'execution_mode' => 'immediate', 'api_schema' => { 'request_headers' => { 'key' => 'test-value' }, 'url' => 'test-value', 'method' => 'GET', 'path_params_schema' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true } }, 'query_params_schema' => { 'properties' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true } }, 'required' => ['test-value'] }, 'request_body_schema' => { 'description' => 'test-value', 'dynamic_variable' => 'test-value', 'constant_value' => {}, 'is_omitted' => true, 'required' => ['test-value'] }, 'response_body_schema' => { 'description' => 'test-value', 'dynamic_variable' => 'test-value', 'constant_value' => {}, 'is_omitted' => true, 'required' => ['test-value'] }, 'response_filter' => { 'filters' => ['test-value'] }, 'content_type' => 'application/json', 'auth_resolved_params' => ['test-value'], 'auth_connection' => { 'auth_connection_id' => 'test-value' } }, 'follow_redirects' => true, 'follow_redirects_allowed_domains' => ['test-value'] }

    instance = ::Elevenlabs::Types::WebhookToolConfigOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

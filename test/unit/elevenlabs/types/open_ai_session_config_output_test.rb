# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class OpenAiSessionConfigOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'type' => 'realtime', 'model' => 'eleven_realtime_v1_mini', 'instructions' => 'test-value', 'output_modalities' => ['test-value'], 'audio' => { 'input' => {}, 'output' => { 'voice' => 'test-value' } }, 'tools' => [{ 'name' => 'test-value', 'description' => 'test-value', 'parameters' => {}, 'response_timeout_secs' => 1 }], 'tool_choice' => 'test-value', 'temperature' => 1, 'max_response_output_tokens' => 1, 'max_duration_seconds' => 60, 'tracing' => 'auto' }

    instance = ::Elevenlabs::Types::OpenAiSessionConfigOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

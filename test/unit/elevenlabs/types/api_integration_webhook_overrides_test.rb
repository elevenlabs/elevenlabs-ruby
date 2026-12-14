# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ApiIntegrationWebhookOverridesTest < Minitest::Test
  def test_round_trip
    wire = { 'schema_overrides' => { 'key' => { 'constant_value' => 'test-value' } }, 'response_filter_mode' => 'all', 'response_filters' => ['test-value'], 'request_headers' => { 'key' => 'test-value' } }

    instance = ::Elevenlabs::Types::ApiIntegrationWebhookOverrides.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

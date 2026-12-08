# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ResellerWelcomeCopyRequestTest < Minitest::Test
  def test_round_trip
    wire = { 'details_table' => [{ 'label' => [{ 'type' => 'text', 'value' => 'test-value' }], 'value' => [{ 'type' => 'text', 'value' => 'test-value' }] }], 'subject' => [{ 'type' => 'text', 'value' => 'test-value' }], 'heading' => [{ 'type' => 'text', 'value' => 'test-value' }], 'greeting' => [{ 'type' => 'text', 'value' => 'test-value' }], 'intro' => [{ 'type' => 'text', 'value' => 'test-value' }], 'body' => [{ 'type' => 'text', 'value' => 'test-value' }], 'cta_label' => [{ 'type' => 'text', 'value' => 'test-value' }], 'closing' => [{ 'type' => 'text', 'value' => 'test-value' }] }

    instance = ::Elevenlabs::Reception::WelcomeEmail::Types::ResellerWelcomeCopyRequest.new(wire)

    assert_equal(wire, instance.to_h.except('language'))
  end
end

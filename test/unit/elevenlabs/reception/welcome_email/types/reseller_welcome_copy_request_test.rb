# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ResellerWelcomeCopyRequestTest < Minitest::Test
  def test_round_trip
    wire = { 'details_table' => [{ 'label' => [{ 'value' => 'test-value' }], 'value' => [{ 'value' => 'test-value' }] }], 'subject' => [{ 'value' => 'test-value' }], 'heading' => [{ 'value' => 'test-value' }], 'greeting' => [{ 'value' => 'test-value' }], 'intro' => [{ 'value' => 'test-value' }], 'body' => [{ 'value' => 'test-value' }], 'cta_label' => [{ 'value' => 'test-value' }], 'closing' => [{ 'value' => 'test-value' }] }

    instance = ::Elevenlabs::Reception::WelcomeEmail::Types::ResellerWelcomeCopyRequest.new(wire)

    assert_equal(wire, instance.to_h.except('language'))
  end
end

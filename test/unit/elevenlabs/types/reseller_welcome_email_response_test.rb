# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ResellerWelcomeEmailResponseTest < Minitest::Test
  def test_round_trip
    wire = { 'copy' => { 'details_table' => [{ 'label' => [{ 'type' => 'text', 'value' => 'test-value' }], 'value' => [{ 'type' => 'text', 'value' => 'test-value' }] }], 'subject' => [{ 'type' => 'text', 'value' => 'test-value' }], 'heading' => [{ 'type' => 'text', 'value' => 'test-value' }], 'greeting' => [{ 'type' => 'text', 'value' => 'test-value' }], 'intro' => [{ 'type' => 'text', 'value' => 'test-value' }], 'body' => [{ 'type' => 'text', 'value' => 'test-value' }], 'cta_label' => [{ 'type' => 'text', 'value' => 'test-value' }], 'closing' => [{ 'type' => 'text', 'value' => 'test-value' }] }, 'is_default' => true, 'language' => 'en', 'allowed_placeholders' => ['test-value'], 'preview' => { 'brand_values' => { 'key' => 'test-value' }, 'from_line' => 'test-value', 'product_name' => 'test-value', 'logo_url' => 'test-value', 'brand_color' => 'test-value', 'button_text_color' => 'test-value' } }

    instance = ::Elevenlabs::Types::ResellerWelcomeEmailResponse.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class WelcomeEmailPreviewTest < Minitest::Test
  def test_round_trip
    wire = { 'brand_values' => { 'key' => 'test-value' }, 'from_line' => 'test-value', 'product_name' => 'test-value', 'logo_url' => 'test-value', 'brand_color' => 'test-value', 'button_text_color' => 'test-value' }

    instance = ::Elevenlabs::Types::WelcomeEmailPreview.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

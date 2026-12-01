# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class GptImage25SunburstRequestTest < Minitest::Test
  def test_round_trip
    wire = { 'webhook' => { 'type' => 'all' }, 'prompt' => 'test-value', 'images' => [{ 'type' => 'generation', 'generation_id' => 'test-value' }], 'mask' => { 'type' => 'generation', 'generation_id' => 'test-value' }, 'quality' => 'low', 'aspect_ratio' => 'auto', 'resolution' => '1K', 'background' => 'transparent', 'model_id' => 'gpt-image-2.5-sunburst' }

    instance = ::Elevenlabs::Types::GptImage25SunburstRequest.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

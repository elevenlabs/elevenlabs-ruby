# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class LargeResultHandlingTest < Minitest::Test
  def test_round_trip
    wire = { 'enabled' => true, 'max_text_result_length' => 262_144, 'max_voice_result_length' => 262_144 }

    instance = ::Elevenlabs::Types::LargeResultHandling.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

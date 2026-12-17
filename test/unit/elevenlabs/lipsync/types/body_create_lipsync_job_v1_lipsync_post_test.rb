# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class BodyCreateLipsyncJobV1LipsyncPostTest < Minitest::Test
  def test_round_trip
    wire = { 'video_file' => 'test-value', 'video_url' => 'test-value', 'audio_file' => 'test-value', 'audio_url' => 'test-value', 'model_id' => 'eleven_lipsync_v1', 'reference' => 'test-value' }

    instance = ::Elevenlabs::Lipsync::Types::BodyCreateLipsyncJobV1LipsyncPost.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

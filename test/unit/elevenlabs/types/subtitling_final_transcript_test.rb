# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class SubtitlingFinalTranscriptTest < Minitest::Test
  def test_round_trip
    wire = { 'message_type' => 'final_transcript', 'text' => 'test-value', 'language_code' => 'test-value' }

    instance = ::Elevenlabs::Types::SubtitlingFinalTranscript.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

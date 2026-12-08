# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class EditedTranscriptTest < Minitest::Test
  def test_round_trip
    wire = { 'message_type' => 'test-value', 'channel_index' => 1, 'text' => 'test-value', 'edited_text' => 'test-value' }

    instance = ::Elevenlabs::Types::EditedTranscript.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

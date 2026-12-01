# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class AgentSpeakerTest < Minitest::Test
  def test_round_trip
    wire = { 'agent_speaker_event' => { 'voice_id' => 'test-value', 'event_id' => 1 }, 'type' => 'agent_speaker' }

    instance = ::Elevenlabs::Types::AgentSpeaker.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

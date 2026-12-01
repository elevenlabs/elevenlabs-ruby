# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class SlackPlatformMetadataTest < Minitest::Test
  def test_round_trip
    wire = { 'conversation_initiation_source' => 'slack_integration', 'channel_id' => 'test-value', 'thread_ts' => 'test-value', 'slack_user_id' => 'test-value', 'team_id' => 'test-value', 'trigger_message_ts' => 'test-value', 'channel_type' => 'test-value' }

    instance = ::Elevenlabs::Types::SlackPlatformMetadata.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

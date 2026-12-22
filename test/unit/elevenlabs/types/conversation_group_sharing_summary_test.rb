# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ConversationGroupSharingSummaryTest < Minitest::Test
  def test_round_trip
    wire = { 'people_count' => 1, 'shared_with_everyone' => true, 'everyone_role' => 'admin' }

    instance = ::Elevenlabs::Types::ConversationGroupSharingSummary.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

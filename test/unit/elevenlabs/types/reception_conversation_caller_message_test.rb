# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ReceptionConversationCallerMessageTest < Minitest::Test
  def test_round_trip
    wire = { 'message_id' => 'test-value', 'body' => 'test-value', 'from_name' => 'test-value', 'from_phone' => 'test-value', 'phone_verified' => true, 'label' => 'test-value', 'priority' => 'emergency', 'created_at_unix' => 1 }

    instance = ::Elevenlabs::Types::ReceptionConversationCallerMessage.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

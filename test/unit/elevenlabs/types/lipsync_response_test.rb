# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class LipsyncResponseTest < Minitest::Test
  def test_round_trip
    wire = { 'lipsync_id' => 'test-value', 'status' => 'preparing', 'model_id' => 'test-value', 'reference' => 'test-value', 'duration_s' => 1, 'outputs' => { 'synced_video' => 'test-value' }, 'error' => { 'code' => 'test-value', 'message' => 'test-value', 'retryable' => true }, 'created_at' => 'test-value', 'completed_at' => 'test-value', 'expires_at' => 'test-value' }

    instance = ::Elevenlabs::Types::LipsyncResponse.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

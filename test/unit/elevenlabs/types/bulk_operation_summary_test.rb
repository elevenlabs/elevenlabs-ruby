# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class BulkOperationSummaryTest < Minitest::Test
  def test_round_trip
    wire = { 'batch_id' => 'test-value', 'operation' => 'test-value', 'status' => 'pending', 'error' => { 'code' => 'test-value', 'message' => 'test-value' }, 'counts' => { 'total' => 1, 'succeeded' => 1, 'failed' => 1, 'pending' => 1 }, 'created_at_unix' => 1, 'updated_at_unix' => 1, 'completed_at_unix' => 1 }

    instance = ::Elevenlabs::Types::BulkOperationSummary.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

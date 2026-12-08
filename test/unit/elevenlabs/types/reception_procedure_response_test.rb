# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ReceptionProcedureResponseTest < Minitest::Test
  def test_round_trip
    wire = { 'name' => 'test-value', 'trigger' => 'test-value', 'body' => 'test-value', 'id' => 'test-value', 'created_at_unix' => 1, 'updated_at_unix' => 1, 'source_key' => 'test-value', 'missing_tools' => ['test-value'] }

    instance = ::Elevenlabs::Types::ReceptionProcedureResponse.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

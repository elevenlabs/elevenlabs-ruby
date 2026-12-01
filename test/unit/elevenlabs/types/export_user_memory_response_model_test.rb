# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ExportUserMemoryResponseModelTest < Minitest::Test
  def test_round_trip
    wire = { 'agent_id' => 'test-value', 'user_id' => 'test-value', 'exported_at_unix_secs' => 1, 'entities' => [{ 'id' => 'test-value', 'name' => 'test-value', 'type' => 'test-value', 'is_user' => true, 'relations' => [{ 'id' => 'test-value', 'attribute' => 'test-value', 'text' => 'test-value', 'valid_from' => 'test-value', 'valid_to' => 'test-value', 'learned_at_unix_secs' => 1, 'invalidated_at_unix_secs' => 1, 'reference_count' => 1, 'last_seen_conversation_id' => 'test-value' }], 'facts' => [{ 'id' => 'test-value', 'attribute' => 'test-value', 'text' => 'test-value', 'valid_from' => 'test-value', 'valid_to' => 'test-value', 'learned_at_unix_secs' => 1, 'invalidated_at_unix_secs' => 1, 'reference_count' => 1, 'last_seen_conversation_id' => 'test-value' }], 'events' => [{ 'id' => 'test-value', 'attribute' => 'test-value', 'text' => 'test-value', 'valid_from' => 'test-value', 'valid_to' => 'test-value', 'learned_at_unix_secs' => 1, 'invalidated_at_unix_secs' => 1, 'reference_count' => 1, 'last_seen_conversation_id' => 'test-value' }] }] }

    instance = ::Elevenlabs::Types::ExportUserMemoryResponseModel.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

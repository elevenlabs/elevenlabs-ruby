# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class KnowledgeBaseDocumentEntryTest < Minitest::Test
  def test_round_trip
    wire = { 'type' => 'document', 'document_id' => 'test-value', 'content' => 'test-value', 'truncated' => true }

    instance = ::Elevenlabs::Types::KnowledgeBaseDocumentEntry.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

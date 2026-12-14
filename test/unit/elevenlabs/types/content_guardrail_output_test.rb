# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ContentGuardrailOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'execution_mode' => 'streaming', 'config' => { 'sexual' => { 'is_enabled' => true }, 'violence' => { 'is_enabled' => true }, 'harassment' => { 'is_enabled' => true }, 'self_harm' => { 'is_enabled' => true }, 'profanity' => { 'is_enabled' => true }, 'religion_or_politics' => { 'is_enabled' => true }, 'medical_and_legal_information' => { 'is_enabled' => true } }, 'trigger_action' => {} }

    instance = ::Elevenlabs::Types::ContentGuardrailOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

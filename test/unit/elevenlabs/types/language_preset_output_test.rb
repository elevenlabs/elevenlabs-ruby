# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class LanguagePresetOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'overrides' => { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'stability' => 1, 'speed' => 1, 'similarity_boost' => 1, 'clone_strength' => 1, 'gain_db' => 1 }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1 }, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'max_conversation_duration_message' => 'test-value' } }, 'first_message_translation' => { 'source_hash' => 'test-value', 'text' => 'test-value' }, 'soft_timeout_translation' => { 'source_hash' => 'test-value', 'text' => 'test-value' }, 'noisy_environment_message_translation' => { 'source_hash' => 'test-value', 'text' => 'test-value' } }

    instance = ::Elevenlabs::Types::LanguagePresetOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

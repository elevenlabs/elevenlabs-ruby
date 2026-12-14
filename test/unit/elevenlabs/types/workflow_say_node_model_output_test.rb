# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class WorkflowSayNodeModelOutputTest < Minitest::Test
  def test_round_trip
    wire = { 'type' => 'say', 'label' => 'test-value', 'position' => { 'x' => 1, 'y' => 1 }, 'edge_order' => ['test-value'], 'conversation_config' => { 'asr' => { 'keywords' => ['test-value'] }, 'turn' => { 'turn_timeout' => 1, 'initial_wait_time' => 1, 'silence_end_call_timeout' => 1, 'speculative_turn' => true, 'retranscribe_on_turn_timeout' => true, 'interruption_ignore_terms' => ['test-value'], 'interruption_ignore_term_languages' => ['test-value'], 'merge_with_default_ignore_terms' => true, 'transcribe_on_disabled_interruptions' => true, 'noisy_environment_message' => 'test-value' }, 'tts' => { 'voice_id' => 'test-value', 'expressive_mode' => true, 'stability' => 1, 'speed' => 1, 'similarity_boost' => 1, 'clone_strength' => 1, 'gain_db' => 1, 'enable_phoneme_tags' => true }, 'conversation' => { 'text_only' => true, 'max_duration_seconds' => 1, 'monitoring_enabled' => true, 'source_attribution' => true }, 'language_presets' => { 'key' => { 'overrides' => {} } }, 'vad' => {}, 'agent' => { 'first_message' => 'test-value', 'language' => 'test-value', 'hinglish_mode' => true, 'disable_first_message_interruptions' => true, 'max_conversation_duration_message' => 'test-value' } }, 'additional_prompt' => 'test-value', 'additional_knowledge_base' => [{ 'type' => 'file', 'name' => 'test-value', 'id' => 'test-value', 'usage_mode' => 'prompt' }], 'additional_tool_ids' => ['test-value'], 'message' => { 'type' => 'literal', 'text' => 'test-value', 'text_translations' => { 'key' => { 'value' => 'test-value' } } }, 'wait_for_speech_completion' => true, 'wait_for_user_response' => true }

    instance = ::Elevenlabs::Types::WorkflowSayNodeModelOutput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

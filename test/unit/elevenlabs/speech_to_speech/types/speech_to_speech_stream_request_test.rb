# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class SpeechToSpeechStreamRequestTest < Minitest::Test
  def test_round_trip
    wire = { 'audio' => 'test-value', 'model_id' => 'test-value', 'voice_settings' => 'test-value', 'seed' => 1, 'remove_background_noise' => true, 'file_format' => 'pcm_s16le_16', 'voice_changer_mode' => 'speech', 'pitch_shift_semitones' => -24, 'accent_strength' => 0, 'melody_strength' => 0, 'cadence_strength' => 0, 'target_accent' => 'american' }

    instance = ::Elevenlabs::SpeechToSpeech::Types::SpeechToSpeechStreamRequest.new(wire)

    assert_equal(wire, instance.to_h.except('voice_id', 'enable_logging', 'optimize_streaming_latency', 'output_format'))
  end
end

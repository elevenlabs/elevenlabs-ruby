# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class BodyRunPvcTrainingV1VoicesPvcVoiceIdTrainPostTest < Minitest::Test
  def test_round_trip
    wire = { 'model_id' => 'test-value' }

    instance = ::Elevenlabs::Voices::Pvc::Types::BodyRunPvcTrainingV1VoicesPvcVoiceIdTrainPost.new(wire)

    assert_equal(wire, instance.to_h.except('voice_id'))
  end
end

# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class BodyRevertABranchToAVersionV1ConvaiAgentsAgentIdBranchesBranchIdRevertPostTest < Minitest::Test
  def test_round_trip
    wire = { 'version_id' => 'test-value', 'expected_tip_version_id' => 'test-value' }

    instance = ::Elevenlabs::Agents::Branches::Types::BodyRevertABranchToAVersionV1ConvaiAgentsAgentIdBranchesBranchIdRevertPost.new(wire)

    assert_equal(wire, instance.to_h.except('agent_id', 'branch_id'))
  end
end

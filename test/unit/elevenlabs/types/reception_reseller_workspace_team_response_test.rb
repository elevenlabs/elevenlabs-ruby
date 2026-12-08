# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class ReceptionResellerWorkspaceTeamResponseTest < Minitest::Test
  def test_round_trip
    wire = { 'members' => [{ 'user_id' => 'test-value', 'email' => 'test-value', 'first_name' => 'test-value', 'is_owner' => true, 'is_admin' => true, 'picture_url' => 'test-value', 'is_suspended' => true }], 'invites' => [{ 'email' => 'test-value', 'seat_type' => 'workspace_admin', 'inviting_user_email' => 'test-value', 'created_at_unix' => 1 }], 'max_team_members' => 1, 'seats_used' => 1 }

    instance = ::Elevenlabs::Types::ReceptionResellerWorkspaceTeamResponse.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

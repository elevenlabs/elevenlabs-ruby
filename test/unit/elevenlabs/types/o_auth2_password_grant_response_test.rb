# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class OAuth2PasswordGrantResponseTest < Minitest::Test
  def test_round_trip
    wire = { 'name' => 'test-value', 'auth_type' => 'oauth2_password_grant', 'provider' => 'test-value', 'token_url' => 'test-value', 'username' => 'test-value', 'credential_id' => 'test-value', 'scopes' => ['test-value'], 'id' => 'test-value', 'used_by' => { 'tools' => [{ 'id' => 'test-value', 'name' => 'test-value', 'created_at_unix_secs' => 1, 'access_level' => 'admin' }], 'mcp_servers' => [{ 'id' => 'test-value', 'name' => 'test-value', 'created_at_unix_secs' => 1, 'access_level' => 'admin' }], 'integration_connections' => [{ 'id' => 'test-value', 'name' => 'test-value' }], 'environment_variables' => [{ 'id' => 'test-value', 'label' => 'test-value' }] }, 'status' => 'active', 'status_detail' => 'test-value', 'status_updated_at' => 'test-value' }

    instance = ::Elevenlabs::Types::OAuth2PasswordGrantResponse.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

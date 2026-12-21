# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class OAuth2JwtResponseTest < Minitest::Test
  def test_round_trip
    wire = { 'name' => 'test-value', 'auth_type' => 'oauth2_jwt', 'provider' => 'test-value', 'algorithm' => 'HS256', 'key_id' => 'test-value', 'issuer' => 'test-value', 'audience' => 'test-value', 'subject' => 'test-value', 'expiration_seconds' => 60, 'extra_params' => { 'key' => 'test-value' }, 'extra_headers' => { 'key' => 'test-value' }, 'token_url' => 'test-value', 'scopes' => ['test-value'], 'token_response_field' => 'access_token', 'jwt_usage' => 'authorization_grant', 'id' => 'test-value', 'used_by' => { 'tools' => [{ 'id' => 'test-value', 'name' => 'test-value', 'created_at_unix_secs' => 1, 'access_level' => 'admin' }], 'mcp_servers' => [{ 'id' => 'test-value', 'name' => 'test-value', 'created_at_unix_secs' => 1, 'access_level' => 'admin' }], 'integration_connections' => [{ 'id' => 'test-value', 'name' => 'test-value' }], 'environment_variables' => [{ 'id' => 'test-value', 'label' => 'test-value' }] }, 'status' => 'active', 'status_detail' => 'test-value', 'status_updated_at' => 'test-value' }

    instance = ::Elevenlabs::Types::OAuth2JwtResponse.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

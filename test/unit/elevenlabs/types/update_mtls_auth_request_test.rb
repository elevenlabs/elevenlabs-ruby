# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class UpdateMtlsAuthRequestTest < Minitest::Test
  def test_round_trip
    wire = { 'auth_type' => 'mtls', 'provider' => 'test-value', 'client_certificate' => 'test-value', 'client_key' => 'test-value', 'ca_certificate' => 'test-value', 'key_passphrase' => 'test-value' }

    instance = ::Elevenlabs::Types::UpdateMtlsAuthRequest.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

# frozen_string_literal: true

require 'elevenlabs'
require 'minitest/autorun'

# Round-trip test generated for FSDK-1716. Proves the model's deserialize/serialize pair is
# actually wire-shaped -- not just that it runs -- by asserting the exact wire hash it started
# from comes back out unchanged.
class AnyOfJsonSchemaPropertyInputTest < Minitest::Test
  def test_round_trip
    wire = { 'any_of' => [{ 'property_kind' => 'array', 'description' => 'test-value', 'dynamic_variable' => 'test-value', 'constant_value' => {}, 'is_omitted' => true, 'type' => 'object', 'required' => ['test-value'], 'properties' => { 'key' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true } }, 'required_constraints' => {}, 'additional_properties' => { 'type' => 'boolean', 'description' => 'test-value', 'enum' => ['test-value'], 'is_system_provided' => true, 'dynamic_variable' => 'test-value', 'allowed_values_dynamic_variable' => 'test-value', 'is_omitted' => true } }], 'discriminator' => 'test-value', 'description' => 'test-value' }

    instance = ::Elevenlabs::Types::AnyOfJsonSchemaPropertyInput.new(wire)

    assert_equal(wire, instance.to_h)
  end
end

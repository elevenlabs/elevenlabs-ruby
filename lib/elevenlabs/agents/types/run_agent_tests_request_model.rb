# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Types
      class RunAgentTestsRequestModel < ::Elevenlabs::Internal::Types::Model
        # The id of an agent. This is returned on agent creation.
        field :agent_id, -> { String }, optional: false, nullable: false
        # Optional name for the test invocation.
        field :name, -> { String }, optional: true, nullable: true
        # List of tests to run on the agent
        field :tests, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::SingleTestRunRequestModel] }, optional: false, nullable: false
        # Configuration overrides to use for testing. If not provided, the agent's default configuration will be used.
        field :agent_config_override, -> { ::Elevenlabs::Types::AdhocAgentConfigOverrideForTestRequestModel }, optional: true, nullable: true
        # ID of the branch to run the tests on. If not provided, the tests will be run on the agent's main branch.
        field :branch_id, -> { String }, optional: true, nullable: true
        # Number of times to run each test. When greater than 1, results are grouped and summarized.
        field :repeat_count, -> { Integer }, optional: true, nullable: false

        def validate!
          ::Elevenlabs::Validator.validate_string!(name, 'name', min_length: 1, max_length: 256)
          ::Elevenlabs::Validator.validate_array!(tests, 'tests', min_items: 1, max_items: 5000)
          ::Elevenlabs::Validator.validate_integer!(repeat_count, 'repeat_count', min: 1, max: 50)
        end

        def self.load(str)
          coerce(::JSON.parse(str, symbolize_names: true))
        end

        def self.dump(value)
          coerced = coerce(value)
          ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
        end
      end
    end
  end
end

# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Deployments
      module Types
        class BodyCreateOrUpdateDeploymentsV1ConvaiAgentsAgentIDDeploymentsPost < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false
          field :deployment_request, -> { ::Elevenlabs::Types::AgentDeploymentRequest }, optional: false, nullable: false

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
end

# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Receptionists
      module Rules
        module Types
          # Request model for creating a new agent rule.
          class ReceptionCreateAgentRuleRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the receptionist. List them with `GET /v1/reception/customer-facing-agents`.
            field :agent_id, -> { String }, optional: false, nullable: false
            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
            field :title, -> { String }, optional: false, nullable: false
            field :description, -> { String }, optional: false, nullable: false
            # How strictly the receptionist follows a rule.
            field :priority, -> { ::Elevenlabs::Types::RulePriority }, optional: true, nullable: false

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
end

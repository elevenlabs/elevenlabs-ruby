# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Branches
      module Types
        class BodyRevertABranchToAVersionV1ConvaiAgentsAgentIdBranchesBranchIdRevertPost < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false
          # Unique identifier for the branch.
          field :branch_id, -> { String }, optional: false, nullable: false
          # Version of the agent whose content the branch goes back to.
          field :version_id, -> { String }, optional: false, nullable: false
          # Tip version of the branch the caller last saw. If the branch has a different tip when the revert runs, nothing changes and the request fails with 409 `branch_tip_changed`: load the branch again and retry.
          field :expected_tip_version_id, -> { String }, optional: false, nullable: false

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

# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Procedures
      module Types
        class GetProceduresRequest < ::Elevenlabs::Internal::Types::Model
          # Agent ID to get the procedure draft from
          field :agent_id, -> { String }, optional: false, nullable: false

          # Branch ID to get the procedure draft from
          field :branch_id, -> { String }, optional: false, nullable: false

          # The procedure ID
          field :procedure_id, -> { String }, optional: false, nullable: false

          # The version ID to retrieve. If omitted, returns the version at branch HEAD.
          field :version_id, -> { String }, optional: true, nullable: true

          # The agent version ID to retrieve the procedure for.
          field :agent_version_id, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end

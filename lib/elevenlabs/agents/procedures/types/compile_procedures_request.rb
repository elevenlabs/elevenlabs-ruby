# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Procedures
      module Types
        class CompileProceduresRequest < ::Elevenlabs::Internal::Types::Model
          # Agent ID to get the procedure draft from
          field :agent_id, -> { String }, optional: false, nullable: false

          # Branch ID to get the procedure draft from
          field :branch_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end

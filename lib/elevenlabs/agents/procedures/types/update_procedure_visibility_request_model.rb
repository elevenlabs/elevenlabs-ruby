# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Procedures
      module Types
        class UpdateProcedureVisibilityRequestModel < ::Elevenlabs::Internal::Types::Model
          # Agent ID to get the procedure draft from
          field :agent_id, -> { String }, optional: false, nullable: false
          # Branch ID to get the procedure draft from
          field :branch_id, -> { String }, optional: false, nullable: false
          # The procedure ID
          field :procedure_id, -> { String }, optional: false, nullable: false
          # The condition that controls if the procedure is visible to the agent in its procedure menu. Null clears it, so the procedure is always visible.
          field :visibility, -> { ::Elevenlabs::Types::ProcedureVisibilityInput }, optional: false, nullable: false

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

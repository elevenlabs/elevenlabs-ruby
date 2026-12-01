# frozen_string_literal: true

module Elevenlabs
  module Agents
    module UserMemory
      module Facts
        module Types
          class DeleteFactsRequest < ::Elevenlabs::Internal::Types::Model
            field :agent_id, -> { String }, optional: false, nullable: false

            field :fact_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

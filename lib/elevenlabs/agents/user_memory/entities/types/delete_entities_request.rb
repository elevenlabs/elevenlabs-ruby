# frozen_string_literal: true

module Elevenlabs
  module Agents
    module UserMemory
      module Entities
        module Types
          class DeleteEntitiesRequest < ::Elevenlabs::Internal::Types::Model
            # The id of an agent.
            field :agent_id, -> { String }, optional: false, nullable: false

            # ID of the entity, as listed by Export User Memory.
            field :entity_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

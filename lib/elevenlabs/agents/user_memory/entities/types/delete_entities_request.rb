# frozen_string_literal: true

module Elevenlabs
  module Agents
    module UserMemory
      module Entities
        module Types
          class DeleteEntitiesRequest < ::Elevenlabs::Internal::Types::Model
            field :agent_id, -> { String }, optional: false, nullable: false

            field :entity_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end

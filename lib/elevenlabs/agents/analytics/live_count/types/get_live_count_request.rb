# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Analytics
      module LiveCount
        module Types
          class GetLiveCountRequest < ::Elevenlabs::Internal::Types::Model
            # The id of an agent to restrict the analytics to.
            field :agent_id, -> { String }, optional: true, nullable: true

            # Restrict analytics to the union of the given agents. Takes precedence over `agent_id` when both are supplied.
            field :agent_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
          end
        end
      end
    end
  end
end

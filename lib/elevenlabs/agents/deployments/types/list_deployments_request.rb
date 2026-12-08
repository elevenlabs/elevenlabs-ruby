# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Deployments
      module Types
        class ListDeploymentsRequest < ::Elevenlabs::Internal::Types::Model
          # The id of an agent. This is returned on agent creation.
          field :agent_id, -> { String }, optional: false, nullable: false

          # Page number, starting at 1
          field :page, -> { Integer }, optional: true, nullable: true

          # How many results at most should be returned
          field :page_size, -> { Integer }, optional: true, nullable: true
        end
      end
    end
  end
end
